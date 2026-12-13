import PlLaw.Ext

/-! DU/2002/34: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_34
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/117" => .obowiazujacy
  | "DU/1983/68" => .uchylony
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/385" => .uchylony
  | "DU/1991/450" => .uchylony
  | "DU/1991/75" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/314" => .uchylony
  | "DU/1992/84" => .obowiazujacy
  | "DU/1993/602" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/368" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/17" => .uchylony
  | "DU/1995/681" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/34" => .uchylony
  | "DU/1996/636" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/590" => .uchylony
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/950" => .uchylony
  | "DU/1998/1115" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/310" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1129" => .obowiazujacy
  | "DU/2001/1193" => .uchylony
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1383" => .obowiazujacy
  | "DU/2001/1788" => .obowiazujacy
  | "DU/2001/877" => .obowiazujacy
  | "DU/2001/924" => .obowiazujacy
  | "DU/2002/33" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1992/254"⟩, ⟨0, "DU/1994/150"⟩, ⟨0, "DU/1994/547"⟩, ⟨0, "DU/1995/261"⟩, ⟨0, "DU/1996/460"⟩, ⟨0, "DU/1998/1126"⟩, ⟨0, "DU/2000/136"⟩, ⟨0, "DU/2001/1194"⟩, ⟨16, "DU/1990/206"⟩, ⟨16, "DU/1992/84"⟩, ⟨16, "DU/1993/602"⟩, ⟨16, "DU/1994/37"⟩, ⟨16, "DU/1995/681"⟩, ⟨16, "DU/1998/668"⟩, ⟨16, "DU/1998/1118"⟩, ⟨16, "DU/2001/877"⟩, ⟨16, "DU/1974/117"⟩, ⟨17, "DU/1992/254"⟩, ⟨17, "DU/1994/3"⟩, ⟨17, "DU/1994/163"⟩, ⟨17, "DU/1994/591"⟩, ⟨17, "DU/1996/110"⟩, ⟨17, "DU/1997/661"⟩, ⟨17, "DU/1997/770"⟩, ⟨17, "DU/1997/943"⟩, ⟨17, "DU/1998/668"⟩, ⟨17, "DU/1998/1115"⟩, ⟨17, "DU/2000/1268"⟩, ⟨17, "DU/2000/1314"⟩, ⟨17, "DU/2001/924"⟩, ⟨17, "DU/2001/1129"⟩, ⟨17, "DU/2001/1383"⟩, ⟨17, "DU/2002/33"⟩, ⟨18, "DU/1998/204"⟩, ⟨18, "DU/1998/668"⟩, ⟨18, "DU/1998/1118"⟩, ⟨18, "DU/1999/360"⟩, ⟨18, "DU/1999/862"⟩, ⟨18, "DU/2000/136"⟩, ⟨18, "DU/2001/1070"⟩, ⟨18, "DU/2001/1788"⟩, ⟨18, "DU/1991/75"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1994/368"⟩, ⟨16, "DU/1983/68"⟩, ⟨16, "DU/1991/450"⟩, ⟨16, "DU/1995/17"⟩, ⟨16, "DU/1996/636"⟩, ⟨16, "DU/1997/153"⟩, ⟨17, "DU/1990/385"⟩, ⟨17, "DU/1991/450"⟩, ⟨17, "DU/1992/314"⟩, ⟨17, "DU/1994/509"⟩, ⟨17, "DU/1996/34"⟩, ⟨17, "DU/1997/153"⟩, ⟨17, "DU/1997/590"⟩, ⟨17, "DU/1998/310"⟩, ⟨17, "DU/2001/1193"⟩, ⟨18, "DU/1997/950"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_34
