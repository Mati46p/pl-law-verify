import PlLaw.Ext

/-! DU/1996/475: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_475
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2002/1069" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1997/926"⟩, ⟨11, "DU/1997/926"⟩, ⟨14, "DU/1997/926"⟩, ⟨15, "DU/1997/926"⟩, ⟨57, "DU/2016/65"⟩, ⟨124, "DU/1960/168"⟩, ⟨158, "DU/1960/168"⟩, ⟨170, "DU/1997/926"⟩, ⟨196, "DU/1997/553"⟩, ⟨203, "DU/1997/776"⟩, ⟨210, "DU/1960/168"⟩, ⟨240, "DU/1997/553"⟩, ⟨271, "DU/2018/1668"⟩, ⟨272, "DU/2002/1679"⟩, ⟨395, "DU/2018/646"⟩, ⟨396, "DU/2002/1069"⟩, ⟨397, "DU/1994/591"⟩, ⟨400, "DU/2020/2320"⟩, ⟨473, "DU/1964/93"⟩, ⟨678, "DU/1964/296"⟩, ⟨679, "DU/1964/296"⟩, ⟨703, "DU/1997/555"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_475
