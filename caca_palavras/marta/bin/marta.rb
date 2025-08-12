
require_relative "../lib/arrange.rb"
require_relative "../lib/pdf_output.rb"
require 'optparse'

m = Arrange.new

debug = false

pdf_file = nil

OptionParser.new do |opts|
  opts.banner = "Usage: ruby bin/marta.rb [options]"

  opts.on("--list_width= [20]", Integer, "List width") do |v|
    m.list_width = v
  end

  opts.on("--list_height= [20]", Integer, "List height") do |v|
    m.list_height = v
  end

  opts.on("-d", "--debug", "Debug") do |v|
    debug = v
  end

  opts.on("--pdf_file=", "PDF Output File") do |v|
    pdf_file = v
  end

  opts.on("--words= ", "Words separated by a comma e.g. ri_ce,beans,po_ta_to") do |v|
    # GOO_GLE,IN_TER_NET,CHROME,WHATS_APP,YOU_TU_BE,SAM_SUNG,AN_DROID,WI_FI,E_MAIL,YA_HOO,PASS_WORD,BROW_SER,GES_TURE,BAT_TER_Y

    m.words = v.split(",")
  end

end.parse!

# p m

if pdf_file
    list = debug ? m.mask_debug(m.place_words) : m.mask(m.place_words)
    po = PDFOutput.new
    ww = m.words.map{|w| w.gsub("_", "") }
    po.generate list, ww, pdf_file
else
    if debug
        m.debug
    else
        m.run
    end
end
