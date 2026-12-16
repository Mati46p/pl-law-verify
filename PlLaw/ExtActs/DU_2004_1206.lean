import PlLaw.Ext

/-! DU/2004/1206: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_1206
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/576" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1824" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/596" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2005/2104" => .uchylony
  | "DU/2005/2251" => .obowiazujacy
  | "DU/2005/759" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/2232" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1465" => .uchylony
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2020/1668" => .uchylony
  | "DU/2020/2157" => .obowiazujacy
  | "DU/2020/2268" => .uchylony
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/1005" => .obowiazujacy
  | "DU/2021/1038" => .obowiazujacy
  | "DU/2021/1129" => .uchylony
  | "DU/2021/1595" => .obowiazujacy
  | "DU/2021/1598" => .obowiazujacy
  | "DU/2021/1630" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2021/1834" => .obowiazujacy
  | "DU/2021/1984" => .uchylony
  | "DU/2021/2054" => .obowiazujacy
  | "DU/2021/478" => .uchylony
  | "DU/2021/619" => .obowiazujacy
  | "DU/2021/624" => .uchylony
  | "DU/2021/688" => .obowiazujacy
  | "DU/2021/784" => .obowiazujacy
  | "DU/2021/802" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2019/2020"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2004/1206"⟩, ⟨1, "DU/2019/2020"⟩, ⟨20, "DU/2021/619"⟩, ⟨20, "DU/2021/1630"⟩, ⟨20, "DU/2018/1668"⟩, ⟨157, "DU/2021/1598"⟩, ⟨157, "DU/2021/2054"⟩, ⟨157, "DU/2019/2019"⟩, ⟨221, "DU/2021/688"⟩, ⟨221, "DU/2021/802"⟩, ⟨221, "DU/2021/1005"⟩, ⟨221, "DU/2021/1595"⟩, ⟨221, "DU/2021/784"⟩, ⟨221, "DU/2021/1564"⟩, ⟨221, "DU/2021/1641"⟩, ⟨221, "DU/2005/2251"⟩, ⟨221, "DU/1994/627"⟩, ⟨221, "DU/2003/789"⟩, ⟨221, "DU/2017/1566"⟩, ⟨230, "DU/1964/93"⟩, ⟨256, "DU/2021/1038"⟩, ⟨256, "DU/2021/1834"⟩, ⟨256, "DU/1998/576"⟩, ⟨305, "DU/2005/759"⟩, ⟨307, "DU/2020/568"⟩, ⟨307, "DU/2020/2157"⟩, ⟨307, "DU/2015/1240"⟩, ⟨346, "DU/2015/1240"⟩, ⟨543, "DU/2000/1158"⟩, ⟨543, "DU/2002/253"⟩, ⟨543, "DU/2002/596"⟩, ⟨543, "DU/2002/1824"⟩, ⟨548, "DU/2001/627"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1465"⟩, ⟨20, "DU/2021/478"⟩, ⟨49, "DU/2005/2104"⟩, ⟨156, "DU/2005/2104"⟩, ⟨157, "DU/2021/1129"⟩, ⟨221, "DU/2020/2268"⟩, ⟨221, "DU/2021/1984"⟩, ⟨221, "DU/2021/624"⟩, ⟨222, "DU/1998/1014"⟩, ⟨255, "DU/1998/1014"⟩, ⟨256, "DU/2020/1668"⟩, ⟨307, "DU/2018/2232"⟩, ⟨554, "DU/2000/550"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_1206
