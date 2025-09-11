class Exit < Command
  def run
    exit args.first.to_i
  end
end
