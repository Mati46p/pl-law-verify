import PlLaw.Ext

/-! DU/2021/2328: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2328
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/541" => .obowiazujacy
  | "DU/2018/957" => .obowiazujacy
  | "DU/2023/1123" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/602"⟩, ⟨6, "DU/2011/151"⟩, ⟨25, "DU/1971/114"⟩, ⟨26, "DU/1964/296"⟩, ⟨27, "DU/1997/553"⟩, ⟨29, "DU/1964/93"⟩, ⟨31, "DU/1971/114"⟩, ⟨49, "DU/1991/350"⟩, ⟨50, "DU/1994/627"⟩, ⟨50, "DU/1971/114"⟩, ⟨51, "DU/1997/926"⟩, ⟨52, "DU/2001/1148"⟩, ⟨55, "DU/2003/1152"⟩, ⟨64, "DU/2005/1398"⟩, ⟨64, "DU/1964/93"⟩, ⟨65, "DU/2011/151"⟩, ⟨66, "DU/1971/114"⟩, ⟨81, "DU/1997/602"⟩, ⟨87, "DU/2011/887"⟩, ⟨87, "DU/1964/93"⟩, ⟨87, "DU/1964/296"⟩, ⟨88, "DU/2015/541"⟩, ⟨89, "DU/2015/1844"⟩, ⟨94, "DU/2018/957"⟩, ⟨100, "DU/2003/1152"⟩, ⟨119, "DU/2003/1152"⟩, ⟨139, "DU/2023/1123"⟩, ⟨167, "DU/1971/114"⟩, ⟨171, "DU/2023/1234"⟩, ⟨172, "DU/1997/553"⟩, ⟨173, "DU/1971/114"⟩, ⟨177, "DU/1997/553"⟩, ⟨182, "DU/1997/602"⟩, ⟨185, "DU/1964/296"⟩, ⟨185, "DU/1997/926"⟩, ⟨185, "DU/2005/1398"⟩, ⟨185, "DU/2015/541"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2328
