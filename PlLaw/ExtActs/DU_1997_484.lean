import PlLaw.Ext

/-! DU/1997/484: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_484
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1112" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1322" => .uchylony
  | "DU/2001/1446" => .uchylony
  | "DU/2001/1797" => .uchylony
  | "DU/2001/1802" => .obowiazujacy
  | "DU/2001/320" => .obowiazujacy
  | "DU/2001/41" => .uchylony
  | "DU/2001/810" => .uchylony
  | "DU/2001/83" => .uchylony
  | "DU/2002/1086" => .uchylony
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1826" => .uchylony
  | "DU/2002/2020" => .uchylony
  | "DU/2002/937" => .uchylony
  | "DU/2003/1853" => .uchylony
  | "DU/2003/844" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2003/923" => .uchylony
  | "DU/2004/177" => .uchylony
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/684" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2015/349" => .obowiazujacy
  | "DU/2018/164" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/818" => .obowiazujacy
  | "DU/2021/2133" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/2244" => .uchylony
  | "DU/2022/2483" => .uchylony
  | "DU/2022/2707" => .obowiazujacy
  | "DU/2022/309" => .uchylony
  | "DU/2022/583" => .obowiazujacy
  | "DU/2023/1114" => .obowiazujacy
  | "DU/2023/1193" => .obowiazujacy
  | "DU/2023/1530" => .obowiazujacy
  | "DU/2023/1610" => .uchylony
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/1890" => .obowiazujacy
  | "DU/2023/1933" => .obowiazujacy
  | "DU/2023/1941" => .uchylony
  | "DU/2023/2298" => .obowiazujacy
  | "DU/2023/2488" => .uchylony
  | "DU/2023/2759" => .uchylony
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/571" => .uchylony
  | "DU/2023/646" => .uchylony
  | "DU/2023/760" => .obowiazujacy
  | "DU/2023/825" => .obowiazujacy
  | "DU/2023/859" => .uchylony
  | "DU/2023/926" => .uchylony
  | "DU/2024/167" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1114"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1997/484"⟩, ⟨1, "DU/2023/1114"⟩, ⟨31, "DU/2002/1178"⟩, ⟨40, "DU/2023/825"⟩, ⟨40, "DU/2023/1723"⟩, ⟨40, "DU/2015/238"⟩, ⟨135, "DU/2023/825"⟩, ⟨135, "DU/2023/1723"⟩, ⟨135, "DU/2005/1538"⟩, ⟨177, "DU/1997/939"⟩, ⟨184, "DU/2003/873"⟩, ⟨200, "DU/2023/1615"⟩, ⟨200, "DU/2023/1890"⟩, ⟨200, "DU/2023/1933"⟩, ⟨200, "DU/2014/827"⟩, ⟨200, "DU/1964/93"⟩, ⟨222, "DU/2020/818"⟩, ⟨222, "DU/2014/1146"⟩, ⟨223, "DU/2023/2298"⟩, ⟨223, "DU/2015/349"⟩, ⟨224, "DU/2022/1079"⟩, ⟨225, "DU/2023/412"⟩, ⟨225, "DU/2023/1530"⟩, ⟨243, "DU/2022/2707"⟩, ⟨243, "DU/2023/760"⟩, ⟨243, "DU/2023/1193"⟩, ⟨243, "DU/2023/1688"⟩, ⟨243, "DU/1994/627"⟩, ⟨267, "DU/2001/320"⟩, ⟨275, "DU/2001/1802"⟩, ⟨275, "DU/2003/844"⟩, ⟨284, "DU/2018/164"⟩, ⟨284, "DU/2005/684"⟩, ⟨346, "DU/2020/568"⟩, ⟨346, "DU/2023/1114"⟩, ⟨346, "DU/2021/2133"⟩, ⟨346, "DU/2022/583"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/926"⟩, ⟨31, "DU/2022/309"⟩, ⟨40, "DU/2022/2244"⟩, ⟨135, "DU/2023/646"⟩, ⟨135, "DU/2023/1941"⟩, ⟨177, "DU/2023/2488"⟩, ⟨184, "DU/2023/571"⟩, ⟨200, "DU/2023/2759"⟩, ⟨200, "DU/2023/1610"⟩, ⟨243, "DU/2022/2483"⟩, ⟨266, "DU/2001/83"⟩, ⟨266, "DU/2004/177"⟩, ⟨266, "DU/2001/1446"⟩, ⟨266, "DU/2001/1797"⟩, ⟨266, "DU/2002/937"⟩, ⟨266, "DU/2003/1853"⟩, ⟨266, "DU/2001/810"⟩, ⟨266, "DU/2001/1322"⟩, ⟨266, "DU/2002/1086"⟩, ⟨266, "DU/2003/923"⟩, ⟨267, "DU/1997/117"⟩, ⟨275, "DU/1998/1112"⟩, ⟨275, "DU/2001/41"⟩, ⟨275, "DU/2002/1826"⟩, ⟨275, "DU/2002/2020"⟩, ⟨346, "DU/2023/859"⟩, ⟨346, "DU/2024/167"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_484
