import PlLaw.Ext

/-! DU/1999/931: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_931
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1981/124" => .uchylony
  | "DU/1982/125" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1982/228" => .uchylony
  | "DU/1983/203" => .obowiazujacy
  | "DU/1983/35" => .uchylony
  | "DU/1984/103" => .uchylony
  | "DU/1984/275" => .uchylony
  | "DU/1985/100" => .obowiazujacy
  | "DU/1985/137" => .uchylony
  | "DU/1985/60" => .obowiazujacy
  | "DU/1986/193" => .obowiazujacy
  | "DU/1988/135" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/175" => .uchylony
  | "DU/1989/180" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1990/422" => .obowiazujacy
  | "DU/1990/503" => .uchylony
  | "DU/1990/504" => .uchylony
  | "DU/1990/84" => .uchylony
  | "DU/1991/332" => .uchylony
  | "DU/1991/408" => .uchylony
  | "DU/1991/442" => .uchylony
  | "DU/1991/458" => .uchylony
  | "DU/1992/101" => .obowiazujacy
  | "DU/1992/341" => .uchylony
  | "DU/1992/85" => .obowiazujacy
  | "DU/1993/584" => .uchylony
  | "DU/1993/598" => .uchylony
  | "DU/1994/160" => .uchylony
  | "DU/1994/25" => .uchylony
  | "DU/1994/355" => .uchylony
  | "DU/1994/421" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1994/615" => .uchylony
  | "DU/1994/703" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/406" => .uchylony
  | "DU/1995/443" => .obowiazujacy
  | "DU/1995/475" => .obowiazujacy
  | "DU/1995/641" => .uchylony
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/367" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/621" => .obowiazujacy
  | "DU/1996/640" => .uchylony
  | "DU/1996/720" => .obowiazujacy
  | "DU/1997/1026" => .uchylony
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/183" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/449" => .uchylony
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/485" => .uchylony
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/677" => .uchylony
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/738" => .obowiazujacy
  | "DU/1997/751" => .uchylony
  | "DU/1997/752" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/1997/782" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/884" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/933" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/942" => .uchylony
  | "DU/1997/945" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1063" => .uchylony
  | "DU/1998/1064" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/607" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/669" => .obowiazujacy
  | "DU/1998/682" => .uchylony
  | "DU/1998/717" => .obowiazujacy
  | "DU/1998/886" => .uchylony
  | "DU/1999/180" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/1999/485" => .uchylony
  | "DU/1999/572" => .uchylony
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/729" => .obowiazujacy
  | "DU/1999/775" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/853" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1999/930"⟩, ⟨2, "DU/1985/100"⟩, ⟨2, "DU/1992/85"⟩, ⟨2, "DU/1996/621"⟩, ⟨2, "DU/1996/720"⟩, ⟨2, "DU/1997/770"⟩, ⟨2, "DU/1997/926"⟩, ⟨4, "DU/1997/554"⟩, ⟨4, "DU/1997/770"⟩, ⟨5, "DU/1996/496"⟩, ⟨5, "DU/1997/554"⟩, ⟨6, "DU/1994/591"⟩, ⟨6, "DU/1997/183"⟩, ⟨6, "DU/1997/272"⟩, ⟨6, "DU/1997/554"⟩, ⟨6, "DU/1997/939"⟩, ⟨6, "DU/1998/382"⟩, ⟨6, "DU/1998/668"⟩, ⟨6, "DU/1998/669"⟩, ⟨6, "DU/1999/75"⟩, ⟨7, "DU/1995/702"⟩, ⟨10, "DU/1971/114"⟩, ⟨10, "DU/1982/125"⟩, ⟨10, "DU/1983/203"⟩, ⟨10, "DU/1985/60"⟩, ⟨10, "DU/1985/100"⟩, ⟨10, "DU/1986/193"⟩, ⟨10, "DU/1988/135"⟩, ⟨10, "DU/1989/180"⟩, ⟨10, "DU/1990/422"⟩, ⟨10, "DU/1992/101"⟩, ⟨10, "DU/1994/600"⟩, ⟨10, "DU/1995/29"⟩, ⟨10, "DU/1995/310"⟩, ⟨10, "DU/1995/475"⟩, ⟨10, "DU/1997/349"⟩, ⟨10, "DU/1997/539"⟩, ⟨10, "DU/1997/602"⟩, ⟨10, "DU/1997/661"⟩, ⟨10, "DU/1997/724"⟩, ⟨10, "DU/1997/779"⟩, ⟨10, "DU/1997/884"⟩, ⟨10, "DU/1998/717"⟩, ⟨13, "DU/1982/145"⟩, ⟨13, "DU/1996/496"⟩, ⟨13, "DU/1997/471"⟩, ⟨13, "DU/1998/668"⟩, ⟨13, "DU/1999/853"⟩, ⟨14, "DU/1992/101"⟩, ⟨14, "DU/1995/443"⟩, ⟨14, "DU/1998/668"⟩, ⟨15, "DU/1999/930"⟩, ⟨16, "DU/1999/930"⟩, ⟨17, "DU/1999/930"⟩, ⟨18, "DU/1999/930"⟩, ⟨19, "DU/1999/930"⟩, ⟨20, "DU/1996/367"⟩, ⟨20, "DU/1997/471"⟩, ⟨20, "DU/1997/604"⟩, ⟨20, "DU/1997/679"⟩, ⟨20, "DU/1997/752"⟩, ⟨20, "DU/1997/753"⟩, ⟨20, "DU/1997/769"⟩, ⟨20, "DU/1997/782"⟩, ⟨20, "DU/1998/607"⟩, ⟨20, "DU/1998/1118"⟩, ⟨20, "DU/1999/180"⟩, ⟨20, "DU/1999/636"⟩, ⟨20, "DU/1999/853"⟩, ⟨22, "DU/1997/553"⟩, ⟨22, "DU/1997/840"⟩, ⟨22, "DU/1999/729"⟩, ⟨32, "DU/1997/555"⟩, ⟨34, "DU/1999/930"⟩, ⟨38, "DU/1999/930"⟩, ⟨40, "DU/1999/930"⟩, ⟨42, "DU/1997/557"⟩, ⟨42, "DU/1997/1083"⟩, ⟨44, "DU/1997/738"⟩, ⟨44, "DU/1997/1083"⟩, ⟨53, "DU/1999/930"⟩, ⟨55, "DU/1999/930"⟩, ⟨56, "DU/1999/930"⟩, ⟨57, "DU/1999/930"⟩, ⟨59, "DU/1999/930"⟩, ⟨62, "DU/1999/930"⟩, ⟨63, "DU/1999/930"⟩, ⟨64, "DU/1999/930"⟩, ⟨65, "DU/1999/930"⟩, ⟨66, "DU/1999/930"⟩, ⟨70, "DU/1999/930"⟩, ⟨72, "DU/1999/930"⟩, ⟨73, "DU/1999/930"⟩, ⟨74, "DU/1999/930"⟩, ⟨78, "DU/1999/930"⟩, ⟨79, "DU/1999/930"⟩, ⟨80, "DU/1999/930"⟩, ⟨81, "DU/1999/360"⟩, ⟨81, "DU/1999/778"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/1984/103"⟩, ⟨2, "DU/1990/84"⟩, ⟨2, "DU/1990/503"⟩, ⟨2, "DU/1991/442"⟩, ⟨2, "DU/1991/458"⟩, ⟨2, "DU/1992/341"⟩, ⟨2, "DU/1994/160"⟩, ⟨2, "DU/1994/615"⟩, ⟨2, "DU/1994/703"⟩, ⟨2, "DU/1995/641"⟩, ⟨2, "DU/1996/640"⟩, ⟨2, "DU/1997/449"⟩, ⟨2, "DU/1997/485"⟩, ⟨2, "DU/1997/643"⟩, ⟨2, "DU/1997/945"⟩, ⟨2, "DU/1998/682"⟩, ⟨2, "DU/1998/1063"⟩, ⟨4, "DU/1993/584"⟩, ⟨5, "DU/1993/598"⟩, ⟨5, "DU/1997/1026"⟩, ⟨5, "DU/1999/775"⟩, ⟨6, "DU/1997/754"⟩, ⟨6, "DU/1997/933"⟩, ⟨6, "DU/1997/945"⟩, ⟨6, "DU/1998/1014"⟩, ⟨10, "DU/1981/124"⟩, ⟨10, "DU/1983/35"⟩, ⟨10, "DU/1984/275"⟩, ⟨10, "DU/1988/324"⟩, ⟨10, "DU/1990/297"⟩, ⟨10, "DU/1990/504"⟩, ⟨10, "DU/1991/332"⟩, ⟨10, "DU/1991/408"⟩, ⟨10, "DU/1997/369"⟩, ⟨10, "DU/1997/677"⟩, ⟨10, "DU/1997/942"⟩, ⟨13, "DU/1989/175"⟩, ⟨14, "DU/1982/228"⟩, ⟨20, "DU/1994/25"⟩, ⟨20, "DU/1994/355"⟩, ⟨20, "DU/1994/421"⟩, ⟨20, "DU/1994/509"⟩, ⟨20, "DU/1995/163"⟩, ⟨20, "DU/1995/406"⟩, ⟨20, "DU/1997/751"⟩, ⟨20, "DU/1997/882"⟩, ⟨20, "DU/1998/1064"⟩, ⟨20, "DU/1985/137"⟩, ⟨21, "DU/1999/572"⟩, ⟨21, "DU/1991/442"⟩, ⟨43, "DU/1997/449"⟩, ⟨43, "DU/1998/886"⟩, ⟨43, "DU/1999/483"⟩, ⟨47, "DU/1998/1063"⟩, ⟨81, "DU/1998/1014"⟩, ⟨81, "DU/1999/485"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_931
