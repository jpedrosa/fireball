
class Arrange

    attr_accessor :words, :list_width, :list_height, :_indices

    CHARS = "ABCDEFGIJKLMNOPQRSTUVWXYZ".chars
    CHARS_LEN = CHARS.length

    def initialize
        @list_width = 20
        @list_height = 20
        @words = ["GOO_GLE", "IN_TER_NET", "CHROME", "WHATS_APP", "YOU_TU_BE", "SAM_SUNG", "AN_DROID", "WI_FI", "E_MAIL", "YA_HOO", "PASS_WORD", "BROW_SER",
            "GES_TURE", "BAT_TER_Y"]
    end

    def place_words
        list = []
        @list_height.times {
            list << Array.new(@list_width, "")
        }
        @_indices = []
        (@list_height * @list_width).times{|i| @_indices << i}
        directions = []
        8.times{|i| directions << i }
        @words.map{|w| w.split("_").join.chars }.shuffle.each{|w|
            dd = directions.shuffle
            @_indices.shuffle.each {|i|
                ir = (i / @list_width).to_i
                ic = i - (ir * @list_width)
                done = false
                dd.each{|direction|
                    c = list[ir][ic]
                    offset = 0
                    case direction
                    when 0 # up
                        while c == ""
                            offset += 1
                            if offset >= w.length
                                w.length.times{|j| list[ir - j][ic] = w[j] }
                                done = true
                                break
                            elsif ir - offset < 0
                                break
                            else
                                c = list[ir - offset][ic]
                            end
                        end
                    when 1 # up right
                        while c == ""
                            offset += 1
                            if offset >= w.length
                                w.length.times{|j| list[ir - j][ic + j] = w[j] }
                                done = true
                                break
                            elsif ic + offset >= @list_width || ir - offset < 0
                                break
                            else
                                c = list[ir - offset][ic + offset]
                            end
                        end
                    when 2 # right
                        while c == ""
                            offset += 1
                            if offset >= w.length
                                w.length.times{|j| list[ir][ic + j] = w[j] }
                                done = true
                                break
                            elsif ic + offset >= @list_width
                                break
                            else
                                c = list[ir][ic + offset]
                            end
                        end
                    when 3 # bottom right
                        while c == ""
                            offset += 1
                            if offset >= w.length
                                w.length.times{|j| list[ir + j][ic + j] = w[j] }
                                done = true
                                break
                            elsif ic + offset >= @list_width || ir + offset >= @list_height
                                break
                            else
                                c = list[ir + offset][ic + offset]
                            end
                        end
                    when 4 # bottom
                        while c == ""
                            offset += 1
                            if offset >= w.length
                                w.length.times{|j| list[ir + j][ic] = w[j] }
                                done = true
                                break
                            elsif ir + offset >= @list_height
                                break
                            else
                                c = list[ir + offset][ic]
                            end
                        end
                    when 5 # bottom left
                        while c == ""
                            offset += 1
                            if offset >= w.length
                                w.length.times{|j| list[ir + j][ic - j] = w[j] }
                                done = true
                                break
                            elsif ic - offset < 0 || ir + offset >= @list_height
                                break
                            else
                                c = list[ir + offset][ic - offset]
                            end
                        end
                    when 6 # left
                        while c == ""
                            offset += 1
                            if offset >= w.length
                                w.length.times{|j| list[ir][ic - j] = w[j] }
                                done = true
                                break
                            elsif ic - offset < 0
                                break
                            else
                                c = list[ir][ic - offset]
                            end
                        end
                    else # up left
                        while c == ""
                            offset += 1
                            if offset >= w.length
                                w.length.times{|j| list[ir - j][ic - j] = w[j] }
                                done = true
                                break
                            elsif ic - offset < 0 || ir - offset < 0
                                break
                            else
                                c = list[ir - offset][ic - offset]
                            end
                        end
                    end
                    if done
                        break
                    end
                }
                if done
                    break
                end
            }
        }
        list
    end

    def mask_debug list
        @_indices.shuffle.each {|i|
            ir = (i / @list_width).to_i
            ic = i - (ir * @list_width)
            c = list[ir][ic]
            if c == ""
                list[ir][ic] = "-"
            end
        }
        list
    end

    def mask list
        silabas = @words.map{|w| w.split("_")}.flatten.uniq.map{|sil| sil.chars}
        @_indices.shuffle.each {|i|
            ir = (i / @list_width).to_i
            ic = i - (ir * @list_width)
            c = list[ir][ic]
            if c == ""
                if rand(8) >= 7 # sil_or_rand
                    list[ir][ic] = CHARS[rand(CHARS_LEN)]
                else
                    sil = silabas[rand(silabas.length)]
                    sil_len = sil.length
                    sil_pos = rand(sil_len)
                    sil_order = rand(2)
                    list[ir][ic] = sil[sil_pos]
                    place_char = proc { 
                        if sil_order == 0
                            sil_pos += 1
                            if sil_pos >= sil_len
                                sil_pos = 0
                            end
                        else # reverse
                            sil_pos -= 1
                            if sil_pos < 0
                                sil_pos = sil_len - 1
                            end
                        end
                        list[ir][ic] = sil[sil_pos]
                    }
                    case rand(8)
                    when 0 # up
                        (sil_len - 1).times {
                            ir -= 1
                            if ir < 0 || list[ir][ic] != ""
                                break
                            end
                            place_char.call
                        }
                    when 1 # up right
                        (sil_len - 1).times {
                            ir -= 1
                            ic += 1
                            if ir < 0 || ic >= @list_width || list[ir][ic] != ""
                                break
                            end
                            place_char.call
                        }
                    when 2 # right
                        (sil_len - 1).times {
                            ic += 1
                            if ic >= @list_width || list[ir][ic] != ""
                                break
                            end
                            place_char.call
                        }
                    when 3 # bottom right
                        (sil_len - 1).times {
                            ir += 1
                            ic += 1
                            if ir >= @list_height || ic >= @list_width || list[ir][ic] != ""
                                break
                            end
                            place_char.call
                        }
                    when 4 # bottom
                        (sil_len - 1).times {
                            ir += 1
                            if ir >= @list_height || list[ir][ic] != ""
                                break
                            end
                            place_char.call
                        }
                    when 5 # bottom left
                        (sil_len - 1).times {
                            ir += 1
                            ic -= 1
                            if ir >= @list_height || ic < 0 || list[ir][ic] != ""
                                break
                            end
                            place_char.call
                        }
                    when 6 # left
                        (sil_len - 1).times {
                            ic -= 1
                            if ic < 0 || list[ir][ic] != ""
                                break
                            end
                            place_char.call
                        }
                    else # 7 - up left
                        (sil_len - 1).times {
                            ir -= 1
                            ic -= 1
                            if ir < 0 || ic < 0 || list[ir][ic] != ""
                                break
                            end
                            place_char.call
                        }
                    end
                end
            end
        }
        list
    end

    def fill_up
        mask(place_words)
        # mask_debug(place_words)
    end


    def print_up a 
        a.each{|r|
            puts r.join
        }
    end

    def run
        print_up fill_up
    end

    def debug
        print_up mask_debug(place_words)
    end
    
end