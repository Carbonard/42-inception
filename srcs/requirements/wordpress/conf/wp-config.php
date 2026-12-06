<?php
/**
 * The base configuration for WordPress
 *
 * The wp-config.php creation script uses this file during the installation.
 * You don't have to use the website, you can copy this file to "wp-config.php"
 * and fill in the values.
 *
 * This file contains the following configurations:
 *
 * * Database settings
 * * Secret keys
 * * Database table prefix
 * * ABSPATH
 *
 * @link https://developer.wordpress.org/advanced-administration/wordpress/wp-config/
 *
 * @package WordPress
 */

// ** Database settings - You can get this info from your web host ** //
/** The name of the database for WordPress */
define( 'DB_NAME', getenv('WP_DB_NAME') );

/** Database username */
define( 'DB_USER', getenv('WP_DB_USER') );

/** Database password */
define( 'DB_PASSWORD', file_get_contents('/run/secrets/wp_db_password') );

/** Database hostname */
define( 'DB_HOST', getenv('DB_HOST') );

/** Database charset to use in creating database tables. */
define( 'DB_CHARSET', 'utf8mb4' );

/** The database collate type. Don't change this if in doubt. */
define( 'DB_COLLATE', '' );

file_put_contents('/tmp/db_name', getenv('WP_DB_NAME'));

/**#@+
 * Authentication unique keys and salts.
 *
 * Change these to different unique phrases! You can generate these using
 * the {@link https://api.wordpress.org/secret-key/1.1/salt/ WordPress.org secret-key service}.
 *
 * You can change these at any point in time to invalidate all existing cookies.
 * This will force all users to have to log in again.
 *
 * @since 2.6.0
 */
define( 'AUTH_KEY',         'KgDpKq0@Z%fN4;cV02x<@N8mz<g(h{-k+D:86Bg{Vh8X5K>rz(5l5*{kB ~6F(^C' );
define( 'SECURE_AUTH_KEY',  'iw Ug,FO+ds_xs$GC#@%pfAm!Y+&/dFUfOq9fi:KPsQt{iiAd`*C=^#_K!h HE.K' );
define( 'LOGGED_IN_KEY',    'vN{CP:q4QGs rlFQBqR)DO`(&%L^iO}}Qn`[i%!M_$Av]:<WV^W^]O#c{nJT#L`R' );
define( 'NONCE_KEY',        '*n<xUfZMoHIU,?67-8jM,p(bxKqYG<5BL<@%D<1Z&tNgC*JgDmHdf`6`ZT8UTn!6' );
define( 'AUTH_SALT',        'Bt B[1Pg9%X@qPML#6iF;=X Y)z;ITR9,4R[rr8hc_u(goaV#i^@U!4#>% m~51s' );
define( 'SECURE_AUTH_SALT', 'V=8!0(d*W=3Uz~v4{0b0Okxh(Iz%N}nu]8l$OBN2o V@c.t{v:ErG(z7|`g31V*c' );
define( 'LOGGED_IN_SALT',   'baMc)e{|_)ZN;nyS!)m:5OV@%(V,Du3oH_y?x2x6b9Yk{T tWZR,aHBp],<+!,V>' );
define( 'NONCE_SALT',       'xWd6s$c~%;qxx81[b}rV*(/Y&{q*E,[?AUVKghx PYrSO0Pl6Fx|R)w[JE;!N?sY' );

/**#@-*/

/**
 * WordPress database table prefix.
 *
 * You can have multiple installations in one database if you give each
 * a unique prefix. Only numbers, letters, and underscores please!
 *
 * At the installation time, database tables are created with the specified prefix.
 * Changing this value after WordPress is installed will make your site think
 * it has not been installed.
 *
 * @link https://developer.wordpress.org/advanced-administration/wordpress/wp-config/#table-prefix
 */
$table_prefix = 'wp_';

/**
 * For developers: WordPress debugging mode.
 *
 * Change this to true to enable the display of notices during development.
 * It is strongly recommended that plugin and theme developers use WP_DEBUG
 * in their development environments.
 *
 * For information on other constants that can be used for debugging,
 * visit the documentation.
 *
 * @link https://developer.wordpress.org/advanced-administration/debug/debug-wordpress/
 */
define( 'WP_DEBUG', false );

/* Add any custom values between this line and the "stop editing" line. */



/* That's all, stop editing! Happy publishing. */

/** Absolute path to the WordPress directory. */
if ( ! defined( 'ABSPATH' ) ) {
	define( 'ABSPATH', __DIR__ . '/' );
}

/** Sets up WordPress vars and included files. */
require_once ABSPATH . 'wp-settings.php';
