import PlLaw.Ext

/-! DU/2019/1590: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1590
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/152" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2015/1087" => .obowiazujacy
  | "DU/2015/1991" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/823" => .obowiazujacy
  | "DU/2017/1524" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2017/865" => .uchylony
  | "DU/2018/2190" => .uchylony
  | "DU/2018/2219" => .obowiazujacy
  | "DU/2018/2429" => .obowiazujacy
  | "DU/2018/697" => .obowiazujacy
  | "DU/2019/1096" => .obowiazujacy
  | "DU/2019/1127" => .uchylony
  | "DU/2019/1373" => .uchylony
  | "DU/2019/1394" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1553" => .obowiazujacy
  | "DU/2019/1556" => .obowiazujacy
  | "DU/2019/1590" => .obowiazujacy
  | "DU/2019/162" => .uchylony
  | "DU/2019/300" => .uchylony
  | "DU/2019/303" => .obowiazujacy
  | "DU/2019/357" => .uchylony
  | "DU/2019/399" => .obowiazujacy
  | "DU/2019/408" => .uchylony
  | "DU/2019/492" => .obowiazujacy
  | "DU/2019/499" => .uchylony
  | "DU/2019/537" => .uchylony
  | "DU/2019/576" => .uchylony
  | "DU/2019/577" => .obowiazujacy
  | "DU/2019/645" => .uchylony
  | "DU/2019/700" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/784" => .uchylony
  | "DU/2019/848" => .obowiazujacy
  | "DU/2019/959" => .obowiazujacy
  | "DU/2019/993" => .uchylony
  | "DU/2019/999" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/577"⟩, ⟨0, "DU/2019/730"⟩, ⟨0, "DU/1997/152"⟩, ⟨3, "DU/2019/303"⟩, ⟨3, "DU/2019/730"⟩, ⟨3, "DU/2019/1495"⟩, ⟨3, "DU/2019/1553"⟩, ⟨3, "DU/1998/887"⟩, ⟨4, "DU/1999/636"⟩, ⟨13, "DU/2019/399"⟩, ⟨13, "DU/2019/959"⟩, ⟨13, "DU/2019/1495"⟩, ⟨13, "DU/2019/1542"⟩, ⟨13, "DU/2019/1556"⟩, ⟨13, "DU/2001/1381"⟩, ⟨39, "DU/2019/1394"⟩, ⟨39, "DU/2004/2135"⟩, ⟨108, "DU/2019/730"⟩, ⟨108, "DU/2019/848"⟩, ⟨108, "DU/2005/565"⟩, ⟨127, "DU/2006/1410"⟩, ⟨133, "DU/2019/1128"⟩, ⟨133, "DU/2009/417"⟩, ⟨134, "DU/2019/730"⟩, ⟨134, "DU/2011/657"⟩, ⟨207, "DU/2019/999"⟩, ⟨207, "DU/2019/1096"⟩, ⟨207, "DU/2011/696"⟩, ⟨218, "DU/2019/577"⟩, ⟨218, "DU/2019/1490"⟩, ⟨218, "DU/2011/1039"⟩, ⟨223, "DU/2019/730"⟩, ⟨223, "DU/2015/1087"⟩, ⟨224, "DU/2015/1991"⟩, ⟨227, "DU/2016/823"⟩, ⟨227, "DU/2017/1524"⟩, ⟨230, "DU/2016/1579"⟩, ⟨233, "DU/2019/730"⟩, ⟨233, "DU/2017/2217"⟩, ⟨234, "DU/2019/730"⟩, ⟨234, "DU/2019/1590"⟩, ⟨234, "DU/2011/657"⟩, ⟨241, "DU/2018/697"⟩, ⟨242, "DU/2018/2429"⟩, ⟨267, "DU/2018/2219"⟩, ⟨267, "DU/2019/492"⟩, ⟨267, "DU/2019/730"⟩, ⟨267, "DU/2019/959"⟩, ⟨267, "DU/2011/654"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/537"⟩, ⟨3, "DU/2019/300"⟩, ⟨4, "DU/2019/645"⟩, ⟨13, "DU/2019/499"⟩, ⟨39, "DU/2019/1373"⟩, ⟨108, "DU/2019/700"⟩, ⟨127, "DU/2019/993"⟩, ⟨133, "DU/2019/1127"⟩, ⟨134, "DU/2019/408"⟩, ⟨207, "DU/2019/784"⟩, ⟨218, "DU/2019/576"⟩, ⟨223, "DU/2017/865"⟩, ⟨230, "DU/2019/162"⟩, ⟨233, "DU/2019/357"⟩, ⟨234, "DU/2019/408"⟩, ⟨267, "DU/2018/2190"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1590
