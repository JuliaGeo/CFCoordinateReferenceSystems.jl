# Mappings between CF grid mapping names, PROJ/EPSG method names, and conversion functions.
# CF grid mapping names are from CF Conventions Appendix F.
# PROJ method names are from the EPSG registry.
# Mapping structure derived from pyproj (https://github.com/pyproj4/pyproj).
const GRID_MAPPING_NAME_MAP = Dict{String,Function}(
    "albers_conical_equal_area" => _albers_conical_equal_area,
    "azimuthal_equidistant" => _azimuthal_equidistant,
    "geostationary" => _geostationary,
    "lambert_azimuthal_equal_area" => _lambert_azimuthal_equal_area,
    "lambert_conformal_conic" => _lambert_conformal_conic,
    "lambert_cylindrical_equal_area" => _lambert_cylindrical_equal_area,
    "mercator" => _mercator,
    "oblique_mercator" => _oblique_mercator,
    "orthographic" => _orthographic,
    "polar_stereographic" => _polar_stereographic,
    "sinusoidal" => _sinusoidal,
    "stereographic" => _stereographic,
    "transverse_mercator" => _transverse_mercator,
    "vertical_perspective" => _vertical_perspective,
)

const GEOGRAPHIC_GRID_MAPPING_NAME_MAP = Dict{String,Function}(
    "rotated_latitude_longitude" => _rotated_latitude_longitude
)

const PROJJSON_METHOD_NAME_MAP = Dict{String,Function}(
    "Albers Equal Area" => _albers_conical_equal_area__to_cf,
    "Modified Azimuthal Equidistant" => _azimuthal_equidistant__to_cf,
    "Azimuthal Equidistant" => _azimuthal_equidistant__to_cf,
    "Geostationary Satellite (Sweep X)" => _geostationary__to_cf,
    "Geostationary Satellite (Sweep Y)" => _geostationary__to_cf,
    "Lambert Azimuthal Equal Area" => _lambert_azimuthal_equal_area__to_cf,
    "Lambert Conformal Conic (1SP)" => _lambert_conformal_conic__to_cf,
    "Lambert Conformal Conic (2SP)" => _lambert_conformal_conic__to_cf,
    # PROJ uses "Conic Conformal" ordering in some cases
    "Lambert Conic Conformal (1SP)" => _lambert_conformal_conic__to_cf,
    "Lambert Conic Conformal (2SP)" => _lambert_conformal_conic__to_cf,
    "Lambert Cylindrical Equal Area" => _lambert_cylindrical_equal_area__to_cf,
    "Mercator (variant A)" => _mercator__to_cf,
    "Mercator (variant B)" => _mercator__to_cf,
    "Hotine Oblique Mercator (variant B)" => _oblique_mercator__to_cf,
    "Orthographic" => _orthographic__to_cf,
    "Polar Stereographic (variant A)" => _polar_stereographic__to_cf,
    "Polar Stereographic (variant B)" => _polar_stereographic__to_cf,
    "Sinusoidal" => _sinusoidal__to_cf,
    "Stereographic" => _stereographic__to_cf,
    "Transverse Mercator" => _transverse_mercator__to_cf,
    "Vertical Perspective" => _vertical_perspective__to_cf,
)

# Copied from PROJ so we dont have to call it for something so trivial
const PRIME_MERIDIAN_LONGITUDE = LittleDict(
    "Copenhagen" => 12.57775,
    "Greenwich" => 0.0,
    "Lisbon" => -9.131906111,
    "Paris" => 2.33722917,
    "Bogota" => -74.080916667,
    "Madrid" => -3.687375,
    "Rome" => 12.452333333,
    "Bern" => 7.439583333,
    "Jakarta" => 106.807719444,
    "Ferro" => -17.666666667,
    "Brussels" => 4.367975,
    "Stockholm" => 18.058277778,
    "Athens" => 23.7163375,
    "Oslo" => 10.722916667,
    "Paris RGS" => 2.337208333,
)

const UNIT_DEGREE = "degree" 

const DEFAULT_ELLIPSOIDAL_2D_AXIS_MAP = [
    LittleDict(
        "name" => "Longitude",
        "abbreviation" => "lon",
        "direction" => "east",
        "unit" => UNIT_DEGREE,
    ),
    LittleDict(
        "name" => "Latitude",
        "abbreviation" => "lat",
        "direction" => "north",
        "unit" => UNIT_DEGREE,
    ),
]

