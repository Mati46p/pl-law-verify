import PlLaw.Ext

/-! DU/1999/636: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_636
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/336" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/280" => .uchylony
  | "DU/1975/232" => .uchylony
  | "DU/1976/235" => .uchylony
  | "DU/1982/210" => .obowiazujacy
  | "DU/1983/135" => .uchylony
  | "DU/1983/143" => .uchylony
  | "DU/1985/137" => .uchylony
  | "DU/1985/138" => .uchylony
  | "DU/1985/15" => .uchylony
  | "DU/1986/202" => .uchylony
  | "DU/1989/156" => .uchylony
  | "DU/1989/190" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/21" => .uchylony
  | "DU/1989/250" => .uchylony
  | "DU/1990/206" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/450" => .uchylony
  | "DU/1991/457" => .uchylony
  | "DU/1991/474" => .obowiazujacy
  | "DU/1994/25" => .uchylony
  | "DU/1994/355" => .uchylony
  | "DU/1994/421" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/70" => .uchylony
  | "DU/1995/1" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/288" => .uchylony
  | "DU/1995/333" => .uchylony
  | "DU/1995/406" => .uchylony
  | "DU/1995/617" => .uchylony
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/77" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1996/367" => .obowiazujacy
  | "DU/1996/461" => .obowiazujacy
  | "DU/1997/128" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/183" => .obowiazujacy
  | "DU/1997/255" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/569" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/692" => .obowiazujacy
  | "DU/1997/723" => .obowiazujacy
  | "DU/1997/751" => .uchylony
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/782" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/994" => .uchylony
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1064" => .uchylony
  | "DU/1998/1112" => .uchylony
  | "DU/1998/1115" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1123" => .uchylony
  | "DU/1998/25" => .uchylony
  | "DU/1998/431" => .obowiazujacy
  | "DU/1998/607" => .obowiazujacy
  | "DU/1998/651" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/684" => .uchylony
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/180" => .obowiazujacy
  | "DU/1999/399" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1998/887"⟩, ⟨2, "DU/1998/1118"⟩, ⟨2, "DU/1999/228"⟩, ⟨95, "DU/1974/141"⟩, ⟨138, "DU/1974/141"⟩, ⟨144, "DU/1974/141"⟩, ⟨210, "DU/1974/141"⟩, ⟨211, "DU/1974/141"⟩, ⟨295, "DU/1974/141"⟩, ⟨299, "DU/1974/141"⟩, ⟨310, "DU/1960/168"⟩, ⟨354, "DU/1950/336"⟩, ⟨354, "DU/1954/284"⟩, ⟨354, "DU/1998/916"⟩, ⟨355, "DU/1990/206"⟩, ⟨355, "DU/1991/474"⟩, ⟨355, "DU/1996/461"⟩, ⟨355, "DU/1996/585"⟩, ⟨355, "DU/1998/668"⟩, ⟨355, "DU/1998/887"⟩, ⟨355, "DU/1998/1118"⟩, ⟨356, "DU/1995/654"⟩, ⟨356, "DU/1996/32"⟩, ⟨356, "DU/1996/110"⟩, ⟨356, "DU/1996/189"⟩, ⟨356, "DU/1997/183"⟩, ⟨356, "DU/1997/723"⟩, ⟨356, "DU/1997/769"⟩, ⟨356, "DU/1999/399"⟩, ⟨356, "DU/1982/210"⟩, ⟨357, "DU/1996/367"⟩, ⟨357, "DU/1997/471"⟩, ⟨357, "DU/1997/604"⟩, ⟨357, "DU/1997/679"⟩, ⟨357, "DU/1997/752"⟩, ⟨357, "DU/1997/769"⟩, ⟨357, "DU/1997/782"⟩, ⟨357, "DU/1998/607"⟩, ⟨357, "DU/1998/1118"⟩, ⟨357, "DU/1999/180"⟩, ⟨358, "DU/1996/367"⟩, ⟨358, "DU/1997/557"⟩, ⟨358, "DU/1997/604"⟩, ⟨358, "DU/1997/679"⟩, ⟨358, "DU/1997/752"⟩, ⟨358, "DU/1997/782"⟩, ⟨358, "DU/1998/607"⟩, ⟨358, "DU/1998/1016"⟩, ⟨359, "DU/1998/668"⟩, ⟨359, "DU/1998/756"⟩, ⟨359, "DU/1991/24"⟩, ⟨364, "DU/1998/668"⟩, ⟨364, "DU/1998/1118"⟩, ⟨391, "DU/1997/255"⟩, ⟨391, "DU/1997/403"⟩, ⟨391, "DU/1997/569"⟩, ⟨391, "DU/1997/692"⟩, ⟨391, "DU/1997/770"⟩, ⟨391, "DU/1997/776"⟩, ⟨391, "DU/1998/431"⟩, ⟨391, "DU/1998/668"⟩, ⟨391, "DU/1998/887"⟩, ⟨391, "DU/1998/1118"⟩, ⟨395, "DU/1997/152"⟩, ⟨395, "DU/1997/554"⟩, ⟨395, "DU/1998/668"⟩, ⟨395, "DU/1998/1115"⟩, ⟨396, "DU/1998/887"⟩, ⟨396, "DU/1998/1118"⟩, ⟨396, "DU/1999/228"⟩, ⟨408, "DU/1974/141"⟩, ⟨418, "DU/1989/192"⟩, ⟨418, "DU/1991/474"⟩, ⟨418, "DU/1995/77"⟩, ⟨418, "DU/1998/1118"⟩, ⟨419, "DU/1996/461"⟩, ⟨419, "DU/1998/887"⟩, ⟨419, "DU/1998/1118"⟩, ⟨420, "DU/1989/190"⟩, ⟨420, "DU/1990/206"⟩, ⟨420, "DU/1996/461"⟩, ⟨420, "DU/1998/1118"⟩, ⟨421, "DU/1990/206"⟩, ⟨421, "DU/1991/474"⟩, ⟨421, "DU/1996/461"⟩, ⟨421, "DU/1996/585"⟩, ⟨421, "DU/1998/668"⟩, ⟨421, "DU/1998/887"⟩, ⟨421, "DU/1998/1118"⟩, ⟨422, "DU/1990/206"⟩, ⟨422, "DU/1996/461"⟩, ⟨422, "DU/1998/887"⟩, ⟨422, "DU/1998/1118"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨355, "DU/1989/250"⟩, ⟨355, "DU/1991/450"⟩, ⟨355, "DU/1995/17"⟩, ⟨355, "DU/1997/153"⟩, ⟨355, "DU/1976/235"⟩, ⟨356, "DU/1995/288"⟩, ⟨357, "DU/1994/25"⟩, ⟨357, "DU/1994/355"⟩, ⟨357, "DU/1994/421"⟩, ⟨357, "DU/1994/509"⟩, ⟨357, "DU/1995/163"⟩, ⟨357, "DU/1995/406"⟩, ⟨357, "DU/1997/751"⟩, ⟨357, "DU/1997/882"⟩, ⟨357, "DU/1998/1064"⟩, ⟨357, "DU/1985/137"⟩, ⟨358, "DU/1994/70"⟩, ⟨358, "DU/1994/509"⟩, ⟨358, "DU/1995/163"⟩, ⟨358, "DU/1997/994"⟩, ⟨358, "DU/1998/1123"⟩, ⟨358, "DU/1985/138"⟩, ⟨359, "DU/1998/25"⟩, ⟨364, "DU/1998/651"⟩, ⟨391, "DU/1997/128"⟩, ⟨391, "DU/1997/153"⟩, ⟨391, "DU/1998/684"⟩, ⟨391, "DU/1998/1112"⟩, ⟨391, "DU/1995/1"⟩, ⟨418, "DU/1983/143"⟩, ⟨418, "DU/1985/15"⟩, ⟨418, "DU/1986/202"⟩, ⟨418, "DU/1989/21"⟩, ⟨418, "DU/1991/450"⟩, ⟨418, "DU/1991/457"⟩, ⟨418, "DU/1974/280"⟩, ⟨419, "DU/1995/333"⟩, ⟨419, "DU/1995/617"⟩, ⟨419, "DU/1997/153"⟩, ⟨419, "DU/1975/232"⟩, ⟨420, "DU/1983/135"⟩, ⟨420, "DU/1991/450"⟩, ⟨420, "DU/1995/17"⟩, ⟨420, "DU/1997/153"⟩, ⟨421, "DU/1989/250"⟩, ⟨421, "DU/1991/450"⟩, ⟨421, "DU/1995/17"⟩, ⟨421, "DU/1997/153"⟩, ⟨421, "DU/1976/235"⟩, ⟨422, "DU/1989/156"⟩, ⟨422, "DU/1991/450"⟩, ⟨422, "DU/1995/17"⟩, ⟨422, "DU/1997/153"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_636
