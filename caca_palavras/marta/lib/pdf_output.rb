

require "prawn"

class PDFOutput

    W = "W"

    def generate list, words, file_destination
        Prawn::Document.generate(file_destination, page_size: "A4") do # , page_layout: :landscape
            font File.join(__dir__, "../vendor/LUCON.ttf")
            font_size(20)
            cw = width_of(W)
            ch = height_of(W)
            cdiff = (ch - cw) * 0.75
            by = 730 #550
            bx = 20 #0
            bw = (list[0].length + 2) * (cw + cdiff)
            bh = (list.length + 1) * ch 
            my = 2
            ox = 0
            oy = my
            list.each{|row| 
                oy += ch
                ox += ch
                row.each {|c| 
                    draw_text c, at: [bx + ox, by - oy]
                    ox += (cw + cdiff)
                }
                ox = 0
            }
            oy += (ch * 3)
            palavras = words
            pal_len = palavras.length
            pi = 0
            li = pal_len - 1
            while pi < pal_len
                pal = palavras[pi]
                s = pi == li ? "#{pal}." : "#{pal}, "
                pw = width_of(s)
                if (ox + pw) >= bw
                    oy += ch
                    ox = 0
                end
                draw_text s, at: [bx + ox, by - oy]
                ox += pw
                pi += 1
            end
            stroke_rounded_rectangle([bx, by], bw, bh, 10)
        end
    end

end
