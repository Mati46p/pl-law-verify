import PlLaw.Ext

/-! DU/2000/1268: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1268
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1939/419" => .uchylony
  | "DU/1950/336" => .obowiazujacy
  | "DU/1959/169" => .uchylony
  | "DU/1959/170" => .uchylony
  | "DU/1959/62" => .obowiazujacy
  | "DU/1961/318" => .uchylony
  | "DU/1961/320" => .obowiazujacy
  | "DU/1962/153" => .uchylony
  | "DU/1962/48" => .uchylony
  | "DU/1963/169" => .obowiazujacy
  | "DU/1963/279" => .uchylony
  | "DU/1966/150" => .uchylony
  | "DU/1966/151" => .obowiazujacy
  | "DU/1967/110" => .uchylony
  | "DU/1970/245" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/230" => .uchylony
  | "DU/1978/130" => .obowiazujacy
  | "DU/1980/18" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1982/52" => .uchylony
  | "DU/1983/173" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1984/34" => .uchylony
  | "DU/1984/97" => .obowiazujacy
  | "DU/1985/137" => .uchylony
  | "DU/1985/49" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/385" => .uchylony
  | "DU/1990/386" => .uchylony
  | "DU/1990/461" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/178" => .uchylony
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/266" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/452" => .uchylony
  | "DU/1991/91" => .obowiazujacy
  | "DU/1993/247" => .uchylony
  | "DU/1993/248" => .uchylony
  | "DU/1993/249" => .uchylony
  | "DU/1993/584" => .uchylony
  | "DU/1994/160" => .uchylony
  | "DU/1994/288" => .uchylony
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1994/535" => .obowiazujacy
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/682" => .uchylony
  | "DU/1995/713" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | "DU/1996/410" => .uchylony
  | "DU/1996/489" => .uchylony
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/495" => .uchylony
  | "DU/1997/117" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/590" => .uchylony
  | "DU/1997/591" => .uchylony
  | "DU/1997/675" => .uchylony
  | "DU/1997/677" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/6" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/1950/336"⟩, ⟨12, "DU/1959/62"⟩, ⟨45, "DU/1961/320"⟩, ⟨79, "DU/1963/169"⟩, ⟨92, "DU/1966/151"⟩, ⟨111, "DU/1974/141"⟩, ⟨130, "DU/1978/130"⟩, ⟨135, "DU/1980/18"⟩, ⟨150, "DU/1982/230"⟩, ⟨153, "DU/1983/173"⟩, ⟨162, "DU/1983/207"⟩, ⟨170, "DU/1984/97"⟩, ⟨173, "DU/1985/49"⟩, ⟨184, "DU/1985/91"⟩, ⟨197, "DU/1989/154"⟩, ⟨198, "DU/1989/163"⟩, ⟨239, "DU/1990/461"⟩, ⟨249, "DU/1991/91"⟩, ⟨250, "DU/1991/131"⟩, ⟨257, "DU/1991/179"⟩, ⟨258, "DU/1991/266"⟩, ⟨259, "DU/1991/351"⟩, ⟨275, "DU/1991/425"⟩, ⟨287, "DU/1991/444"⟩, ⟨355, "DU/1994/414"⟩, ⟨369, "DU/1994/535"⟩, ⟨370, "DU/1994/547"⟩, ⟨371, "DU/1995/78"⟩, ⟨372, "DU/1995/713"⟩, ⟨412, "DU/1996/492"⟩, ⟨414, "DU/1997/152"⟩, ⟨415, "DU/1997/44"⟩, ⟨417, "DU/1997/557"⟩, ⟨437, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1939/419"⟩, ⟨36, "DU/1959/169"⟩, ⟨37, "DU/1959/170"⟩, ⟨40, "DU/1961/318"⟩, ⟨53, "DU/1962/48"⟩, ⟨65, "DU/1962/153"⟩, ⟨80, "DU/1963/279"⟩, ⟨84, "DU/1966/150"⟩, ⟨101, "DU/1967/110"⟩, ⟨106, "DU/1970/245"⟩, ⟨113, "DU/1974/230"⟩, ⟨136, "DU/1982/52"⟩, ⟨163, "DU/1984/34"⟩, ⟨187, "DU/1985/137"⟩, ⟨218, "DU/1990/385"⟩, ⟨238, "DU/1990/386"⟩, ⟨244, "DU/1990/504"⟩, ⟨256, "DU/1991/178"⟩, ⟨262, "DU/1991/408"⟩, ⟨293, "DU/1991/452"⟩, ⟨315, "DU/1993/247"⟩, ⟨318, "DU/1993/248"⟩, ⟨331, "DU/1993/249"⟩, ⟨336, "DU/1993/584"⟩, ⟨340, "DU/1994/96"⟩, ⟨351, "DU/1994/160"⟩, ⟨354, "DU/1994/288"⟩, ⟨365, "DU/1994/415"⟩, ⟨387, "DU/1995/682"⟩, ⟨390, "DU/1996/113"⟩, ⟨410, "DU/1996/489"⟩, ⟨411, "DU/1996/410"⟩, ⟨413, "DU/1996/495"⟩, ⟨416, "DU/1997/117"⟩, ⟨425, "DU/1997/590"⟩, ⟨428, "DU/1997/591"⟩, ⟨432, "DU/1997/675"⟩, ⟨433, "DU/1997/677"⟩, ⟨438, "DU/2000/6"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1268
