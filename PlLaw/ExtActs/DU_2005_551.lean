import PlLaw.Ext

/-! DU/2005/551: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_551
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/236" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/556" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2000/1037"⟩, ⟨11, "DU/2005/1539"⟩, ⟨23, "DU/1994/591"⟩, ⟨36, "DU/2000/1037"⟩, ⟨37, "DU/2000/1037"⟩, ⟨38, "DU/2000/1037"⟩, ⟨40, "DU/2000/1037"⟩, ⟨50, "DU/2005/1538"⟩, ⟨50, "DU/2000/1037"⟩, ⟨52, "DU/2000/1037"⟩, ⟨58, "DU/2005/1538"⟩, ⟨63, "DU/2000/1037"⟩, ⟨66, "DU/2000/1037"⟩, ⟨71, "DU/1964/296"⟩, ⟨73, "DU/2000/1037"⟩, ⟨108, "DU/2000/1037"⟩, ⟨109, "DU/2000/1037"⟩, ⟨120, "DU/2000/1037"⟩, ⟨121, "DU/2000/1037"⟩, ⟨122, "DU/2000/1037"⟩, ⟨123, "DU/2000/1037"⟩, ⟨140, "DU/2000/1037"⟩, ⟨143, "DU/2000/1037"⟩, ⟨153, "DU/2000/1037"⟩, ⟨168, "DU/2000/1037"⟩, ⟨172, "DU/2000/1037"⟩, ⟨175, "DU/2000/1037"⟩, ⟨179, "DU/2000/1037"⟩, ⟨180, "DU/2000/1037"⟩, ⟨196, "DU/1964/296"⟩, ⟨198, "DU/2000/1037"⟩, ⟨206, "DU/1964/296"⟩, ⟨207, "DU/1964/93"⟩, ⟨207, "DU/1964/296"⟩, ⟨215, "DU/1964/296"⟩, ⟨217, "DU/2002/556"⟩, ⟨251, "DU/1991/234"⟩, ⟨255, "DU/2015/1240"⟩, ⟨299, "DU/1991/236"⟩, ⟨310, "DU/2002/556"⟩, ⟨417, "DU/1964/296"⟩, ⟨424, "DU/1991/234"⟩, ⟨441, "DU/2000/1037"⟩, ⟨442, "DU/2005/1538"⟩, ⟨442, "DU/2000/1037"⟩, ⟨446, "DU/2000/1037"⟩, ⟨448, "DU/2000/1037"⟩, ⟨465, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_551
