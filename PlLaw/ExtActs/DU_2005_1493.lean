import PlLaw.Ext

/-! DU/2005/1493: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1493
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2010/1700" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2015/1255" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨57, "DU/2004/593"⟩, ⟨57, "DU/1982/230"⟩, ⟨91, "DU/2004/593"⟩, ⟨95, "DU/2010/1700"⟩, ⟨109, "DU/2003/873"⟩, ⟨130, "DU/2002/1204"⟩, ⟨134, "DU/2002/1204"⟩, ⟨135, "DU/1960/168"⟩, ⟨141, "DU/2019/1818"⟩, ⟨175, "DU/1971/114"⟩, ⟨187, "DU/1971/114"⟩, ⟨201, "DU/1971/114"⟩, ⟨206, "DU/2002/1204"⟩, ⟨208, "DU/1960/168"⟩, ⟨253, "DU/2019/1818"⟩, ⟨272, "DU/1960/168"⟩, ⟨280, "DU/1999/549"⟩, ⟨330, "DU/1964/296"⟩, ⟨336, "DU/1990/179"⟩, ⟨337, "DU/2001/1353"⟩, ⟨353, "DU/1990/179"⟩, ⟨358, "DU/1997/553"⟩, ⟨359, "DU/2011/887"⟩, ⟨360, "DU/1964/296"⟩, ⟨364, "DU/1997/553"⟩, ⟨365, "DU/1997/553"⟩, ⟨375, "DU/2015/1255"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1493
