import PlLaw.Ext

/-! DU/1999/1255: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_1255
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/282" => .uchylony
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1984/241" => .uchylony
  | "DU/1985/137" => .uchylony
  | "DU/1985/138" => .uchylony
  | "DU/1985/262" => .uchylony
  | "DU/1985/98" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/180" => .uchylony
  | "DU/1990/344" => .uchylony
  | "DU/1990/385" => .uchylony
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/422" => .uchylony
  | "DU/1991/443" => .obowiazujacy
  | "DU/1991/461" => .obowiazujacy
  | "DU/1992/18" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/314" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/1" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/25" => .uchylony
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/355" => .uchylony
  | "DU/1994/421" => .uchylony
  | "DU/1994/48" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/70" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/406" => .uchylony
  | "DU/1995/515" => .obowiazujacy
  | "DU/1995/701" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/269" => .obowiazujacy
  | "DU/1996/283" => .uchylony
  | "DU/1996/34" => .uchylony
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/367" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/44" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/62" => .uchylony
  | "DU/1996/647" => .uchylony
  | "DU/1997/1042" => .obowiazujacy
  | "DU/1997/1080" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/468" => .uchylony
  | "DU/1997/469" => .uchylony
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/496" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/590" => .uchylony
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/678" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/680" => .uchylony
  | "DU/1997/685" => .uchylony
  | "DU/1997/751" => .uchylony
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/1997/782" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/883" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/994" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1015" => .uchylony
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1059" => .uchylony
  | "DU/1998/1064" => .uchylony
  | "DU/1998/1065" => .obowiazujacy
  | "DU/1998/1115" => .obowiazujacy
  | "DU/1998/1116" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1123" => .uchylony
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/310" => .uchylony
  | "DU/1998/607" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/929" => .uchylony
  | "DU/1999/1042" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1236" => .uchylony
  | "DU/1999/180" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/439" => .uchylony
  | "DU/1999/483" => .uchylony
  | "DU/1999/485" => .uchylony
  | "DU/1999/500" => .uchylony
  | "DU/1999/526" => .uchylony
  | "DU/1999/548" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/684" => .uchylony
  | "DU/1999/700" => .uchylony
  | "DU/1999/777" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/1999/853" => .obowiazujacy
  | "DU/1999/931" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1999/360"⟩, ⟨2, "DU/1999/778"⟩, ⟨2, "DU/1992/254"⟩, ⟨2, "DU/1994/3"⟩, ⟨2, "DU/1994/163"⟩, ⟨2, "DU/1994/591"⟩, ⟨2, "DU/1996/110"⟩, ⟨2, "DU/1997/661"⟩, ⟨2, "DU/1997/770"⟩, ⟨2, "DU/1997/943"⟩, ⟨2, "DU/1998/668"⟩, ⟨2, "DU/1998/1115"⟩, ⟨7, "DU/1998/887"⟩, ⟨7, "DU/1998/1118"⟩, ⟨7, "DU/1999/228"⟩, ⟨7, "DU/1999/636"⟩, ⟨7, "DU/1999/875"⟩, ⟨62, "DU/1997/678"⟩, ⟨62, "DU/1997/943"⟩, ⟨63, "DU/1981/101"⟩, ⟨63, "DU/1982/214"⟩, ⟨63, "DU/1987/123"⟩, ⟨63, "DU/1989/178"⟩, ⟨63, "DU/1991/443"⟩, ⟨63, "DU/1995/701"⟩, ⟨63, "DU/1996/350"⟩, ⟨63, "DU/1996/496"⟩, ⟨63, "DU/1998/1016"⟩, ⟨63, "DU/1998/1065"⟩, ⟨66, "DU/1996/367"⟩, ⟨66, "DU/1997/471"⟩, ⟨66, "DU/1997/604"⟩, ⟨66, "DU/1997/679"⟩, ⟨66, "DU/1997/782"⟩, ⟨66, "DU/1999/853"⟩, ⟨67, "DU/1996/367"⟩, ⟨67, "DU/1997/471"⟩, ⟨67, "DU/1997/604"⟩, ⟨67, "DU/1997/679"⟩, ⟨67, "DU/1997/752"⟩, ⟨67, "DU/1997/769"⟩, ⟨67, "DU/1997/782"⟩, ⟨67, "DU/1998/607"⟩, ⟨67, "DU/1998/1118"⟩, ⟨67, "DU/1999/180"⟩, ⟨67, "DU/1999/636"⟩, ⟨67, "DU/1999/853"⟩, ⟨67, "DU/1999/931"⟩, ⟨70, "DU/1996/367"⟩, ⟨70, "DU/1997/557"⟩, ⟨70, "DU/1997/604"⟩, ⟨70, "DU/1997/679"⟩, ⟨70, "DU/1997/752"⟩, ⟨70, "DU/1997/782"⟩, ⟨70, "DU/1998/607"⟩, ⟨70, "DU/1998/1016"⟩, ⟨70, "DU/1999/636"⟩, ⟨70, "DU/1999/853"⟩, ⟨71, "DU/1990/179"⟩, ⟨71, "DU/1991/461"⟩, ⟨71, "DU/1992/254"⟩, ⟨71, "DU/1994/214"⟩, ⟨71, "DU/1995/515"⟩, ⟨71, "DU/1996/269"⟩, ⟨71, "DU/1996/496"⟩, ⟨71, "DU/1997/499"⟩, ⟨71, "DU/1997/554"⟩, ⟨71, "DU/1997/779"⟩, ⟨71, "DU/1997/943"⟩, ⟨71, "DU/1998/668"⟩, ⟨72, "DU/1999/548"⟩, ⟨73, "DU/1997/272"⟩, ⟨73, "DU/1997/554"⟩, ⟨73, "DU/1997/769"⟩, ⟨73, "DU/1997/934"⟩, ⟨77, "DU/1990/462"⟩, ⟨77, "DU/1992/254"⟩, ⟨77, "DU/1993/52"⟩, ⟨77, "DU/1994/214"⟩, ⟨77, "DU/1995/515"⟩, ⟨77, "DU/1996/496"⟩, ⟨77, "DU/1996/583"⟩, ⟨77, "DU/1997/554"⟩, ⟨77, "DU/1997/770"⟩, ⟨78, "DU/1991/400"⟩, ⟨78, "DU/1992/86"⟩, ⟨78, "DU/1992/254"⟩, ⟨78, "DU/1994/214"⟩, ⟨78, "DU/1996/496"⟩, ⟨78, "DU/1996/723"⟩, ⟨78, "DU/1997/554"⟩, ⟨78, "DU/1998/668"⟩, ⟨78, "DU/1999/436"⟩, ⟨79, "DU/1996/496"⟩, ⟨79, "DU/1997/554"⟩, ⟨80, "DU/1998/756"⟩, ⟨80, "DU/1998/887"⟩, ⟨80, "DU/1998/1116"⟩, ⟨83, "DU/1997/348"⟩, ⟨83, "DU/1997/1042"⟩, ⟨83, "DU/1998/594"⟩, ⟨83, "DU/1998/668"⟩, ⟨83, "DU/1998/1126"⟩, ⟨83, "DU/1999/980"⟩, ⟨83, "DU/1999/1042"⟩, ⟨85, "DU/1997/1080"⟩, ⟨88, "DU/1999/360"⟩, ⟨88, "DU/1999/778"⟩, ⟨93, "DU/1999/778"⟩, ⟨103, "DU/1996/496"⟩, ⟨103, "DU/1998/756"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/1998/1014"⟩, ⟨2, "DU/1999/485"⟩, ⟨2, "DU/1990/385"⟩, ⟨2, "DU/1992/314"⟩, ⟨2, "DU/1994/509"⟩, ⟨2, "DU/1996/34"⟩, ⟨2, "DU/1997/153"⟩, ⟨2, "DU/1997/590"⟩, ⟨2, "DU/1998/310"⟩, ⟨7, "DU/1999/802"⟩, ⟨62, "DU/1992/18"⟩, ⟨62, "DU/1995/17"⟩, ⟨62, "DU/1995/163"⟩, ⟨62, "DU/1996/44"⟩, ⟨62, "DU/1996/647"⟩, ⟨62, "DU/1997/496"⟩, ⟨62, "DU/1999/500"⟩, ⟨62, "DU/1974/282"⟩, ⟨63, "DU/1985/98"⟩, ⟨63, "DU/1985/262"⟩, ⟨63, "DU/1993/1"⟩, ⟨63, "DU/1995/163"⟩, ⟨63, "DU/1996/402"⟩, ⟨63, "DU/1996/647"⟩, ⟨63, "DU/1997/469"⟩, ⟨63, "DU/1997/883"⟩, ⟨66, "DU/1994/48"⟩, ⟨66, "DU/1995/163"⟩, ⟨66, "DU/1984/241"⟩, ⟨67, "DU/1994/25"⟩, ⟨67, "DU/1994/355"⟩, ⟨67, "DU/1994/421"⟩, ⟨67, "DU/1994/509"⟩, ⟨67, "DU/1995/163"⟩, ⟨67, "DU/1995/406"⟩, ⟨67, "DU/1997/751"⟩, ⟨67, "DU/1997/882"⟩, ⟨67, "DU/1998/1064"⟩, ⟨67, "DU/1985/137"⟩, ⟨70, "DU/1994/70"⟩, ⟨70, "DU/1994/509"⟩, ⟨70, "DU/1995/163"⟩, ⟨70, "DU/1997/994"⟩, ⟨70, "DU/1998/1123"⟩, ⟨70, "DU/1985/138"⟩, ⟨71, "DU/1991/422"⟩, ⟨71, "DU/1995/17"⟩, ⟨71, "DU/1995/163"⟩, ⟨71, "DU/1997/153"⟩, ⟨71, "DU/1997/680"⟩, ⟨72, "DU/1999/526"⟩, ⟨72, "DU/1990/180"⟩, ⟨73, "DU/1996/62"⟩, ⟨73, "DU/1997/685"⟩, ⟨73, "DU/1998/1015"⟩, ⟨73, "DU/1999/483"⟩, ⟨73, "DU/1999/1178"⟩, ⟨73, "DU/1990/344"⟩, ⟨77, "DU/1991/422"⟩, ⟨77, "DU/1995/17"⟩, ⟨77, "DU/1995/163"⟩, ⟨77, "DU/1997/153"⟩, ⟨78, "DU/1995/17"⟩, ⟨78, "DU/1995/163"⟩, ⟨78, "DU/1997/153"⟩, ⟨78, "DU/1997/680"⟩, ⟨79, "DU/1996/283"⟩, ⟨79, "DU/1997/153"⟩, ⟨79, "DU/1997/883"⟩, ⟨80, "DU/1997/153"⟩, ⟨80, "DU/1997/468"⟩, ⟨80, "DU/1998/929"⟩, ⟨80, "DU/1999/439"⟩, ⟨80, "DU/1999/483"⟩, ⟨80, "DU/1999/700"⟩, ⟨80, "DU/1999/777"⟩, ⟨80, "DU/1999/802"⟩, ⟨80, "DU/1999/1236"⟩, ⟨84, "DU/1997/882"⟩, ⟨85, "DU/1998/1014"⟩, ⟨85, "DU/1999/802"⟩, ⟨88, "DU/1998/1014"⟩, ⟨88, "DU/1999/485"⟩, ⟨93, "DU/1999/483"⟩, ⟨94, "DU/1999/802"⟩, ⟨103, "DU/1995/163"⟩, ⟨103, "DU/1996/647"⟩, ⟨103, "DU/1997/883"⟩, ⟨103, "DU/1998/1014"⟩, ⟨103, "DU/1998/1059"⟩, ⟨103, "DU/1999/684"⟩, ⟨103, "DU/1999/802"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_1255
