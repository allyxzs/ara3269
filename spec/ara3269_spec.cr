require "./spec_helper"

describe Ara3269 do
  it "calculates the deterministic demo" do
    r = Ara3269.demo
    r[0].should be_close(321.685, 0.01)
    r[1].should be_close(163.45, 0.01)
    r[2].should be_close(247.45, 0.01)
    r[3].should be_close(160.8425, 0.01)
  end

  it "applies the variant factor" do
    Ara3269.calculate(84.0, 4.67, 35.0, 30.0, 3)[0].should be_close(466.4432, 0.01)
  end

  it "rejects negative inputs and bad variants" do
    expect_raises(ArgumentError) { Ara3269.calculate(-1.0, 1.0, 1.0, 1.0) }
    expect_raises(ArgumentError) { Ara3269.calculate(1.0, 1.0, 1.0, 1.0, 9) }
  end

  it "serves a trilingual page (EN default, PT, ES) with a saved preference" do
    page = Ara3269::PAGE
    page.should contain(%("en"))
    page.should contain(%("pt"))
    page.should contain(%("es"))
    page.should contain("localStorage")
    page.should contain("data-lang=\"pt\"")
    page.should contain("data-lang=\"es\"")
    page.should contain(Ara3269::NAME_PT)
    page.should contain(Ara3269::NAME_ES)
  end

  it "ships three linked READMEs" do
    File.read("README.md").should contain("README.pt-BR.md")
    File.read("README.md").should contain("README.es.md")
    File.exists?("README.pt-BR.md").should be_true
    File.exists?("README.es.md").should be_true
  end

  it "renders a deterministic chart" do
    Ara3269.grafico_svg.should eq(Ara3269.grafico_svg)
    Ara3269.grafico_svg.should contain("<svg")
  end
end
