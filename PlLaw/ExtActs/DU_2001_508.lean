import PlLaw.Ext

/-! DU/2001/508: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_508
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1972/272" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1984/241" => .uchylony
  | "DU/1985/17" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1992/498" => .uchylony
  | "DU/1993/117" => .uchylony
  | "DU/1993/118" => .uchylony
  | "DU/1993/14" => .uchylony
  | "DU/1993/46" => .uchylony
  | "DU/1994/331" => .uchylony
  | "DU/1994/48" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/368" => .uchylony
  | "DU/1995/515" => .obowiazujacy
  | "DU/1996/367" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/739" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/782" => .obowiazujacy
  | "DU/1997/971" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/853" => .obowiazujacy
  | "DU/2000/1008" => .uchylony
  | "DU/2000/5" => .uchylony
  | "DU/2000/552" => .obowiazujacy
  | "DU/2000/704" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨259, "DU/1964/93"⟩, ⟨525, "DU/1964/93"⟩, ⟨849, "DU/1960/168"⟩, ⟨851, "DU/1960/168"⟩, ⟨852, "DU/1960/168"⟩, ⟨866, "DU/1960/168"⟩, ⟨868, "DU/1960/168"⟩, ⟨958, "DU/1974/141"⟩, ⟨990, "DU/1974/141"⟩, ⟨994, "DU/1974/141"⟩, ⟨1071, "DU/1964/296"⟩, ⟨1127, "DU/1964/296"⟩, ⟨1134, "DU/1996/367"⟩, ⟨1134, "DU/1997/471"⟩, ⟨1134, "DU/1997/604"⟩, ⟨1134, "DU/1997/679"⟩, ⟨1134, "DU/1997/782"⟩, ⟨1134, "DU/1999/853"⟩, ⟨1134, "DU/1999/1255"⟩, ⟨1135, "DU/1995/515"⟩, ⟨1135, "DU/1997/471"⟩, ⟨1135, "DU/1997/679"⟩, ⟨1135, "DU/1997/971"⟩, ⟨1135, "DU/1998/1126"⟩, ⟨1135, "DU/1999/853"⟩, ⟨1135, "DU/2000/552"⟩, ⟨1169, "DU/1997/554"⟩, ⟨1169, "DU/1997/770"⟩, ⟨1170, "DU/1989/192"⟩, ⟨1170, "DU/1997/554"⟩, ⟨1171, "DU/1997/554"⟩, ⟨1171, "DU/1997/770"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1134, "DU/1994/48"⟩, ⟨1134, "DU/1995/163"⟩, ⟨1134, "DU/1984/241"⟩, ⟨1135, "DU/1995/368"⟩, ⟨1135, "DU/1997/739"⟩, ⟨1135, "DU/2000/5"⟩, ⟨1135, "DU/2000/704"⟩, ⟨1135, "DU/2000/1008"⟩, ⟨1169, "DU/1993/117"⟩, ⟨1169, "DU/1972/272"⟩, ⟨1170, "DU/1985/17"⟩, ⟨1170, "DU/1993/46"⟩, ⟨1170, "DU/1994/331"⟩, ⟨1171, "DU/1992/498"⟩, ⟨1172, "DU/1993/118"⟩, ⟨1173, "DU/1993/14"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_508
