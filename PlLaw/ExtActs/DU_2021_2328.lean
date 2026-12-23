import PlLaw.Ext

/-! DU/2021/2328: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2328
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/602"⟩, ⟨23, "DU/1964/296"⟩, ⟨28, "DU/1971/114"⟩, ⟨46, "DU/1991/350"⟩, ⟨47, "DU/1994/627"⟩, ⟨48, "DU/1997/926"⟩, ⟨49, "DU/2001/1148"⟩, ⟨52, "DU/2003/1152"⟩, ⟨61, "DU/2005/1398"⟩, ⟨62, "DU/2011/151"⟩, ⟨76, "DU/1997/602"⟩, ⟨82, "DU/2011/887"⟩, ⟨83, "DU/2015/541"⟩, ⟨84, "DU/2015/1844"⟩, ⟨89, "DU/2018/957"⟩, ⟨95, "DU/2003/1152"⟩, ⟨112, "DU/2015/1844"⟩, ⟨113, "DU/2003/1152"⟩, ⟨165, "DU/1971/114"⟩, ⟨168, "DU/2015/1844"⟩, ⟨169, "DU/1997/553"⟩, ⟨170, "DU/1971/114"⟩, ⟨174, "DU/1997/553"⟩, ⟨179, "DU/1997/602"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2328
