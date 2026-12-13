import PlLaw.Ext

/-! DU/2019/1798: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1798
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/551" => .obowiazujacy
  | "DU/2010/226" => .obowiazujacy
  | "DU/2015/1272" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1857" => .uchylony
  | "DU/2018/124" => .uchylony
  | "DU/2018/2036" => .uchylony
  | "DU/2018/2243" => .obowiazujacy
  | "DU/2018/2244" => .obowiazujacy
  | "DU/2018/2286" => .uchylony
  | "DU/2018/483" => .uchylony
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/1115" => .uchylony
  | "DU/2019/1387" => .uchylony
  | "DU/2019/1438" => .uchylony
  | "DU/2019/1460" => .uchylony
  | "DU/2019/1469" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1500" => .uchylony
  | "DU/2019/1501" => .obowiazujacy
  | "DU/2019/1520" => .obowiazujacy
  | "DU/2019/1553" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2019/1579" => .obowiazujacy
  | "DU/2019/1649" => .obowiazujacy
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2019/492" => .obowiazujacy
  | "DU/2019/505" => .uchylony
  | "DU/2019/623" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/795" => .uchylony
  | "DU/2019/865" => .uchylony
  | "DU/2019/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1543"⟩, ⟨0, "DU/2019/1655"⟩, ⟨0, "DU/2000/1037"⟩, ⟨77, "DU/2019/1469"⟩, ⟨77, "DU/2019/1495"⟩, ⟨77, "DU/2019/1649"⟩, ⟨77, "DU/2019/1655"⟩, ⟨77, "DU/1964/296"⟩, ⟨78, "DU/2019/1495"⟩, ⟨78, "DU/2019/1501"⟩, ⟨78, "DU/2019/1553"⟩, ⟨78, "DU/2019/1579"⟩, ⟨78, "DU/2019/1655"⟩, ⟨78, "DU/1966/151"⟩, ⟨88, "DU/1991/350"⟩, ⟨89, "DU/1992/86"⟩, ⟨90, "DU/2019/1655"⟩, ⟨90, "DU/1997/769"⟩, ⟨97, "DU/2005/551"⟩, ⟨100, "DU/2018/2243"⟩, ⟨100, "DU/2018/2244"⟩, ⟨100, "DU/2019/730"⟩, ⟨100, "DU/2019/875"⟩, ⟨100, "DU/2019/1655"⟩, ⟨100, "DU/2005/1538"⟩, ⟨113, "DU/2019/1655"⟩, ⟨113, "DU/2005/1539"⟩, ⟨126, "DU/2010/226"⟩, ⟨131, "DU/2018/2243"⟩, ⟨131, "DU/2019/1572"⟩, ⟨131, "DU/2019/1655"⟩, ⟨131, "DU/2015/238"⟩, ⟨134, "DU/2019/492"⟩, ⟨134, "DU/2019/1655"⟩, ⟨134, "DU/2015/1272"⟩, ⟨135, "DU/2019/730"⟩, ⟨135, "DU/2019/1495"⟩, ⟨135, "DU/2019/1655"⟩, ⟨135, "DU/2016/996"⟩, ⟨140, "DU/2019/1520"⟩, ⟨140, "DU/2019/1655"⟩, ⟨140, "DU/2018/723"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/505"⟩, ⟨77, "DU/2019/1460"⟩, ⟨78, "DU/2019/1438"⟩, ⟨88, "DU/2019/1387"⟩, ⟨89, "DU/2019/865"⟩, ⟨90, "DU/2019/1500"⟩, ⟨97, "DU/2018/2036"⟩, ⟨100, "DU/2018/2286"⟩, ⟨113, "DU/2019/623"⟩, ⟨126, "DU/2018/124"⟩, ⟨131, "DU/2018/483"⟩, ⟨134, "DU/2017/1857"⟩, ⟨135, "DU/2019/795"⟩, ⟨140, "DU/2019/1115"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1798
