import PlLaw.Ext

/-! DU/1998/1125: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_1125
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1985/137" => .uchylony
  | "DU/1985/138" => .uchylony
  | "DU/1988/132" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/24" => .uchylony
  | "DU/1990/121" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1994/25" => .uchylony
  | "DU/1994/355" => .uchylony
  | "DU/1994/421" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/70" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/406" => .uchylony
  | "DU/1995/640" => .obowiazujacy
  | "DU/1996/367" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/751" => .uchylony
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/782" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1064" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1123" => .uchylony
  | "DU/1998/607" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/717" => .obowiazujacy
  | "DU/1998/860" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨45, "DU/1974/141"⟩, ⟨47, "DU/1998/887"⟩, ⟨76, "DU/1982/214"⟩, ⟨76, "DU/1984/187"⟩, ⟨76, "DU/1988/132"⟩, ⟨76, "DU/1989/178"⟩, ⟨76, "DU/1990/121"⟩, ⟨76, "DU/1991/234"⟩, ⟨76, "DU/1991/400"⟩, ⟨76, "DU/1991/425"⟩, ⟨76, "DU/1992/254"⟩, ⟨76, "DU/1992/451"⟩, ⟨76, "DU/1994/704"⟩, ⟨76, "DU/1995/640"⟩, ⟨76, "DU/1996/496"⟩, ⟨76, "DU/1997/604"⟩, ⟨76, "DU/1997/943"⟩, ⟨76, "DU/1998/860"⟩, ⟨76, "DU/1998/1016"⟩, ⟨76, "DU/1998/1118"⟩, ⟨76, "DU/1998/668"⟩, ⟨76, "DU/1998/717"⟩, ⟨76, "DU/1974/141"⟩, ⟨77, "DU/1996/367"⟩, ⟨77, "DU/1997/471"⟩, ⟨77, "DU/1997/604"⟩, ⟨77, "DU/1997/679"⟩, ⟨77, "DU/1997/769"⟩, ⟨77, "DU/1997/782"⟩, ⟨77, "DU/1998/607"⟩, ⟨77, "DU/1998/1118"⟩, ⟨83, "DU/1996/367"⟩, ⟨83, "DU/1997/557"⟩, ⟨83, "DU/1997/604"⟩, ⟨83, "DU/1997/679"⟩, ⟨83, "DU/1997/752"⟩, ⟨83, "DU/1997/782"⟩, ⟨83, "DU/1998/607"⟩, ⟨83, "DU/1998/1016"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨76, "DU/1989/24"⟩, ⟨76, "DU/1996/402"⟩, ⟨76, "DU/1997/882"⟩, ⟨76, "DU/1998/94"⟩, ⟨77, "DU/1994/25"⟩, ⟨77, "DU/1994/355"⟩, ⟨77, "DU/1994/421"⟩, ⟨77, "DU/1994/509"⟩, ⟨77, "DU/1995/163"⟩, ⟨77, "DU/1995/406"⟩, ⟨77, "DU/1997/751"⟩, ⟨77, "DU/1997/882"⟩, ⟨77, "DU/1998/1064"⟩, ⟨77, "DU/1985/137"⟩, ⟨83, "DU/1994/70"⟩, ⟨83, "DU/1994/509"⟩, ⟨83, "DU/1995/163"⟩, ⟨83, "DU/1997/944"⟩, ⟨83, "DU/1998/1123"⟩, ⟨83, "DU/1985/138"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_1125
