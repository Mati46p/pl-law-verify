import PlLaw.Ext

/-! DU/1996/561: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_561
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1981/123" => .obowiazujacy
  | "DU/1990/298" => .uchylony
  | "DU/1991/149" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/637" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2017/718" => .obowiazujacy
  | "DU/2025/1840" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/1964/93"⟩, ⟨14, "DU/1981/122"⟩, ⟨16, "DU/1974/141"⟩, ⟨19, "DU/1994/591"⟩, ⟨20, "DU/1994/591"⟩, ⟨21, "DU/1994/591"⟩, ⟨41, "DU/1981/122"⟩, ⟨54, "DU/2016/2259"⟩, ⟨70, "DU/2000/1037"⟩, ⟨154, "DU/2016/2259"⟩, ⟨157, "DU/2004/1207"⟩, ⟨177, "DU/2016/2259"⟩, ⟨180, "DU/2016/2259"⟩, ⟨184, "DU/2017/718"⟩, ⟨186, "DU/1991/149"⟩, ⟨187, "DU/2017/718"⟩, ⟨199, "DU/2002/253"⟩, ⟨199, "DU/2016/2259"⟩, ⟨209, "DU/2007/331"⟩, ⟨210, "DU/2009/1240"⟩, ⟨222, "DU/1997/484"⟩, ⟨239, "DU/1981/123"⟩, ⟨278, "DU/2016/2259"⟩, ⟨285, "DU/2016/2259"⟩, ⟨288, "DU/2009/1240"⟩, ⟨289, "DU/2009/1240"⟩, ⟨298, "DU/2001/637"⟩, ⟨299, "DU/2016/2260"⟩, ⟨300, "DU/1997/943"⟩, ⟨302, "DU/2025/1840"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨294, "DU/1990/298"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_561
