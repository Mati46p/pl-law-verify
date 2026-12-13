import PlLaw.Ext

/-! DU/2021/2054: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2054
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/350" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2018/1799" => .uchylony
  | "DU/2018/580" => .uchylony
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/2399" => .uchylony
  | "DU/2020/1133" => .uchylony
  | "DU/2020/1319" => .uchylony
  | "DU/2020/1444" => .uchylony
  | "DU/2020/1517" => .obowiazujacy
  | "DU/2021/1023" => .obowiazujacy
  | "DU/2021/1129" => .uchylony
  | "DU/2021/1236" => .obowiazujacy
  | "DU/2021/1292" => .obowiazujacy
  | "DU/2021/1535" => .obowiazujacy
  | "DU/2021/1559" => .obowiazujacy
  | "DU/2021/1598" => .obowiazujacy
  | "DU/2021/1773" => .obowiazujacy
  | "DU/2021/1834" => .obowiazujacy
  | "DU/2021/1927" => .obowiazujacy
  | "DU/2021/1981" => .obowiazujacy
  | "DU/2021/305" => .uchylony
  | "DU/2021/472" => .obowiazujacy
  | "DU/2021/523" => .uchylony
  | "DU/2021/53" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/1517"⟩, ⟨0, "DU/2021/1023"⟩, ⟨0, "DU/1997/553"⟩, ⟨7, "DU/1996/350"⟩, ⟨12, "DU/2021/472"⟩, ⟨12, "DU/2021/1236"⟩, ⟨12, "DU/1997/557"⟩, ⟨13, "DU/2021/1407"⟩, ⟨13, "DU/1997/604"⟩, ⟨16, "DU/1997/679"⟩, ⟨20, "DU/2021/1236"⟩, ⟨20, "DU/2021/1535"⟩, ⟨20, "DU/2021/1773"⟩, ⟨20, "DU/2021/1927"⟩, ⟨20, "DU/2021/1981"⟩, ⟨20, "DU/2009/1240"⟩, ⟨23, "DU/2010/857"⟩, ⟨24, "DU/2021/1834"⟩, ⟨24, "DU/2011/112"⟩, ⟨25, "DU/2021/1292"⟩, ⟨25, "DU/2021/1559"⟩, ⟨25, "DU/2011/696"⟩, ⟨26, "DU/2021/1598"⟩, ⟨26, "DU/2019/2019"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1444"⟩, ⟨7, "DU/2018/1799"⟩, ⟨12, "DU/2021/53"⟩, ⟨13, "DU/2018/580"⟩, ⟨16, "DU/2019/2399"⟩, ⟨20, "DU/2021/305"⟩, ⟨23, "DU/2020/1133"⟩, ⟨24, "DU/2020/1319"⟩, ⟨25, "DU/2021/523"⟩, ⟨26, "DU/2021/1129"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2054
