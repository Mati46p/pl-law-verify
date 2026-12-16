import PlLaw.Ext

/-! DU/2015/1130: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1130
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2006/1381" => .obowiazujacy
  | "DU/2008/634" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1130" => .obowiazujacy
  | "DU/2015/349" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2018/221" => .obowiazujacy
  | "DU/2018/719" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1505" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1234" => .uchylony
  | "DU/2022/1270" => .obowiazujacy
  | "DU/2022/1634" => .uchylony
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1725" => .obowiazujacy
  | "DU/2022/1747" => .obowiazujacy
  | "DU/2022/1768" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | "DU/2022/329" => .uchylony
  | "DU/2022/646" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/813" => .uchylony
  | "DU/2022/88" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/88"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2015/1130"⟩, ⟨1, "DU/2022/88"⟩, ⟨17, "DU/2016/1947"⟩, ⟨56, "DU/2022/1692"⟩, ⟨56, "DU/2022/1725"⟩, ⟨56, "DU/2022/1747"⟩, ⟨56, "DU/2022/1768"⟩, ⟨56, "DU/2009/1240"⟩, ⟨66, "DU/2009/1240"⟩, ⟨67, "DU/2009/1240"⟩, ⟨138, "DU/2022/655"⟩, ⟨138, "DU/2022/1457"⟩, ⟨138, "DU/2002/1270"⟩, ⟨158, "DU/2022/1270"⟩, ⟨158, "DU/2015/349"⟩, ⟨166, "DU/2022/24"⟩, ⟨166, "DU/2022/88"⟩, ⟨166, "DU/2022/646"⟩, ⟨166, "DU/2022/1079"⟩, ⟨166, "DU/2008/634"⟩, ⟨200, "DU/2002/1270"⟩, ⟨210, "DU/2008/634"⟩, ⟨215, "DU/2009/1240"⟩, ⟨230, "DU/2018/221"⟩, ⟨230, "DU/2006/1381"⟩, ⟨255, "DU/2006/1381"⟩, ⟨260, "DU/2006/1381"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/719"⟩, ⟨17, "DU/2022/813"⟩, ⟨56, "DU/2022/1634"⟩, ⟨138, "DU/2022/329"⟩, ⟨158, "DU/2022/1234"⟩, ⟨166, "DU/2019/1505"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1130
