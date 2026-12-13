import PlLaw.Ext

/-! DU/1995/654: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_654
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1947/270" => .uchylony
  | "DU/1947/467" => .uchylony
  | "DU/1951/110" => .uchylony
  | "DU/1951/75" => .uchylony
  | "DU/1952/108" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1989/21" => .uchylony
  | "DU/1989/22" => .uchylony
  | "DU/1989/443" => .obowiazujacy
  | "DU/1990/517" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/359" => .uchylony
  | "DU/1992/360" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/29" => .obowiazujacy
  | "DU/1993/416" => .uchylony
  | "DU/1993/482" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/368" => .uchylony
  | "DU/1994/369" => .uchylony
  | "DU/1994/406" => .obowiazujacy
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/602" => .uchylony
  | "DU/1994/626" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/703" => .uchylony
  | "DU/1995/18" => .uchylony
  | "DU/1995/25" => .obowiazujacy
  | "DU/1995/288" => .uchylony
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/478" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/1964/93"⟩, ⟨16, "DU/1993/29"⟩, ⟨16, "DU/1994/591"⟩, ⟨49, "DU/1964/93"⟩, ⟨144, "DU/1995/433"⟩, ⟨166, "DU/1982/210"⟩, ⟨167, "DU/1983/207"⟩, ⟨167, "DU/1989/443"⟩, ⟨167, "DU/1995/428"⟩, ⟨168, "DU/1993/29"⟩, ⟨168, "DU/1993/127"⟩, ⟨168, "DU/1993/646"⟩, ⟨168, "DU/1994/591"⟩, ⟨169, "DU/1990/517"⟩, ⟨170, "DU/1993/646"⟩, ⟨170, "DU/1994/163"⟩, ⟨170, "DU/1994/419"⟩, ⟨170, "DU/1994/547"⟩, ⟨170, "DU/1994/626"⟩, ⟨170, "DU/1995/25"⟩, ⟨170, "DU/1991/350"⟩, ⟨181, "DU/1993/646"⟩, ⟨181, "DU/1994/163"⟩, ⟨181, "DU/1994/406"⟩, ⟨181, "DU/1994/419"⟩, ⟨181, "DU/1994/547"⟩, ⟨181, "DU/1994/627"⟩, ⟨181, "DU/1995/25"⟩, ⟨181, "DU/1995/433"⟩, ⟨181, "DU/1995/478"⟩, ⟨181, "DU/1992/86"⟩, ⟨182, "DU/1995/433"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨16, "DU/1992/360"⟩, ⟨16, "DU/1994/2"⟩, ⟨16, "DU/1994/369"⟩, ⟨16, "DU/1994/703"⟩, ⟨16, "DU/1989/22"⟩, ⟨144, "DU/1994/509"⟩, ⟨166, "DU/1995/288"⟩, ⟨168, "DU/1992/359"⟩, ⟨168, "DU/1994/369"⟩, ⟨168, "DU/1995/18"⟩, ⟨168, "DU/1989/21"⟩, ⟨170, "DU/1993/416"⟩, ⟨170, "DU/1994/602"⟩, ⟨181, "DU/1993/482"⟩, ⟨181, "DU/1994/2"⟩, ⟨181, "DU/1994/368"⟩, ⟨181, "DU/1994/602"⟩, ⟨182, "DU/1994/509"⟩, ⟨185, "DU/1995/18"⟩, ⟨190, "DU/1947/270"⟩, ⟨190, "DU/1947/467"⟩, ⟨190, "DU/1951/75"⟩, ⟨190, "DU/1951/110"⟩, ⟨190, "DU/1952/108"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_654
