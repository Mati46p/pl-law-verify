import PlLaw.Ext

/-! DU/2021/1834: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1834
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/101" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1996/356" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2018/1972" => .uchylony
  | "DU/2019/1205" => .uchylony
  | "DU/2019/1282" => .uchylony
  | "DU/2020/1319" => .uchylony
  | "DU/2020/1637" => .uchylony
  | "DU/2020/1668" => .uchylony
  | "DU/2020/2400" => .uchylony
  | "DU/2020/920" => .uchylony
  | "DU/2021/1038" => .obowiazujacy
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1133" => .uchylony
  | "DU/2021/1163" => .obowiazujacy
  | "DU/2021/1236" => .obowiazujacy
  | "DU/2021/1243" => .obowiazujacy
  | "DU/2021/1285" => .uchylony
  | "DU/2021/1292" => .obowiazujacy
  | "DU/2021/1372" => .uchylony
  | "DU/2021/1535" => .obowiazujacy
  | "DU/2021/1551" => .obowiazujacy
  | "DU/2021/1559" => .obowiazujacy
  | "DU/2021/1574" => .obowiazujacy
  | "DU/2021/1621" => .obowiazujacy
  | "DU/2021/1773" => .obowiazujacy
  | "DU/2021/190" => .uchylony
  | "DU/2021/305" => .uchylony
  | "DU/2021/423" => .uchylony
  | "DU/2021/432" => .obowiazujacy
  | "DU/2021/619" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1981/101"⟩, ⟨6, "DU/1990/95"⟩, ⟨7, "DU/2021/1163"⟩, ⟨7, "DU/2021/1243"⟩, ⟨7, "DU/2021/1551"⟩, ⟨7, "DU/2021/1574"⟩, ⟨7, "DU/1991/350"⟩, ⟨8, "DU/1996/356"⟩, ⟨9, "DU/2021/1038"⟩, ⟨9, "DU/1998/578"⟩, ⟨10, "DU/2021/1038"⟩, ⟨10, "DU/1998/576"⟩, ⟨11, "DU/2021/432"⟩, ⟨11, "DU/2021/619"⟩, ⟨11, "DU/2021/1621"⟩, ⟨11, "DU/1998/887"⟩, ⟨21, "DU/2021/1621"⟩, ⟨21, "DU/1999/636"⟩, ⟨22, "DU/2021/1621"⟩, ⟨22, "DU/2002/1673"⟩, ⟨28, "DU/2021/1292"⟩, ⟨28, "DU/2021/1559"⟩, ⟨28, "DU/2021/1773"⟩, ⟨28, "DU/2004/2135"⟩, ⟨36, "DU/2008/1458"⟩, ⟨40, "DU/2011/112"⟩, ⟨44, "DU/2021/1236"⟩, ⟨44, "DU/2021/1535"⟩, ⟨44, "DU/2021/1773"⟩, ⟨44, "DU/2009/1240"⟩, ⟨44, "DU/1981/101"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1637"⟩, ⟨6, "DU/2021/1372"⟩, ⟨7, "DU/2021/1128"⟩, ⟨8, "DU/2018/1972"⟩, ⟨9, "DU/2020/920"⟩, ⟨10, "DU/2020/1668"⟩, ⟨11, "DU/2021/423"⟩, ⟨21, "DU/2021/1133"⟩, ⟨22, "DU/2019/1205"⟩, ⟨28, "DU/2021/1285"⟩, ⟨36, "DU/2019/1282"⟩, ⟨40, "DU/2020/1319"⟩, ⟨44, "DU/2021/305"⟩, ⟨44, "DU/2021/190"⟩, ⟨44, "DU/2020/1637"⟩, ⟨45, "DU/2020/2400"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1834
