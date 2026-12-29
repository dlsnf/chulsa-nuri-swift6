CREATE TABLE IF NOT EXISTS `pin_chulsa` (
  `seq` int(255) NOT NULL AUTO_INCREMENT,
  `type` varchar(10) COLLATE utf8_bin NOT NULL,
  `user_seq` varchar(100) COLLATE utf8_bin NOT NULL,
  `latitude` varchar(30) COLLATE utf8_bin NOT NULL,
  `longitude` varchar(30) COLLATE utf8_bin NOT NULL,
  `address` varchar(100) COLLATE utf8_bin NOT NULL,
  `image_name` varchar(100) COLLATE utf8_bin NOT NULL,
  `body` mediumtext COLLATE utf8_bin,
  `like` int(30) NOT NULL DEFAULT '0',
  `hot_date` datetime NOT NULL,
  `view_count` int(255) NOT NULL DEFAULT '0',
  `status` varchar(10) COLLATE utf8_bin NOT NULL DEFAULT 'able',
  `date_` datetime NOT NULL,
  `ip` varchar(100) COLLATE utf8_bin NOT NULL,
  PRIMARY KEY (`seq`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_bin AUTO_INCREMENT=108 ;

CREATE TABLE IF NOT EXISTS `pin_comment_chulsa` (
  `seq` int(100) NOT NULL AUTO_INCREMENT,
  `user_seq` int(100) NOT NULL,
  `type` varchar(30) COLLATE utf8_bin NOT NULL,
  `pin_seq` int(100) NOT NULL,
  `body` varchar(1000) COLLATE utf8_bin NOT NULL,
  `like` int(100) NOT NULL DEFAULT '0',
  `status` varchar(10) COLLATE utf8_bin NOT NULL DEFAULT 'able',
  `date_` datetime NOT NULL,
  `ip` varchar(100) COLLATE utf8_bin NOT NULL,
  PRIMARY KEY (`seq`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_bin AUTO_INCREMENT=17 ;

CREATE TABLE IF NOT EXISTS `pin_comment_food` (
  `seq` int(100) NOT NULL AUTO_INCREMENT,
  `user_seq` int(100) NOT NULL,
  `type` varchar(30) COLLATE utf8_bin NOT NULL,
  `pin_seq` int(100) NOT NULL,
  `body` varchar(1000) COLLATE utf8_bin NOT NULL,
  `like` int(100) NOT NULL DEFAULT '0',
  `status` varchar(10) COLLATE utf8_bin NOT NULL DEFAULT 'able',
  `date_` datetime NOT NULL,
  `ip` varchar(100) COLLATE utf8_bin NOT NULL,
  PRIMARY KEY (`seq`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_bin AUTO_INCREMENT=3 ;

CREATE TABLE IF NOT EXISTS `pin_food` (
  `seq` int(255) NOT NULL AUTO_INCREMENT,
  `type` varchar(10) COLLATE utf8_bin NOT NULL,
  `user_seq` varchar(100) COLLATE utf8_bin NOT NULL,
  `latitude` varchar(30) COLLATE utf8_bin NOT NULL,
  `longitude` varchar(30) COLLATE utf8_bin NOT NULL,
  `address` varchar(100) COLLATE utf8_bin NOT NULL,
  `image_name` varchar(100) COLLATE utf8_bin NOT NULL,
  `body` mediumtext COLLATE utf8_bin,
  `like` int(30) NOT NULL DEFAULT '0',
  `hot_date` datetime NOT NULL,
  `view_count` int(255) NOT NULL DEFAULT '0',
  `status` varchar(10) COLLATE utf8_bin NOT NULL DEFAULT 'able',
  `date_` datetime NOT NULL,
  `ip` varchar(100) COLLATE utf8_bin NOT NULL,
  PRIMARY KEY (`seq`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_bin AUTO_INCREMENT=20 ;

CREATE TABLE IF NOT EXISTS `pin_like_chulsa` (
  `seq` int(255) NOT NULL AUTO_INCREMENT,
  `user_seq` int(255) NOT NULL,
  `type` varchar(30) COLLATE utf8_bin NOT NULL,
  `pin_seq` varchar(100) COLLATE utf8_bin NOT NULL,
  `date_` datetime NOT NULL,
  `ip` varchar(30) COLLATE utf8_bin NOT NULL,
  PRIMARY KEY (`seq`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_bin AUTO_INCREMENT=168 ;

CREATE TABLE IF NOT EXISTS `pin_like_food` (
  `seq` int(255) NOT NULL AUTO_INCREMENT,
  `user_seq` int(255) NOT NULL,
  `type` varchar(30) COLLATE utf8_bin NOT NULL,
  `pin_seq` varchar(100) COLLATE utf8_bin NOT NULL,
  `date_` datetime NOT NULL,
  `ip` varchar(30) COLLATE utf8_bin NOT NULL,
  PRIMARY KEY (`seq`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_bin AUTO_INCREMENT=20 ;

CREATE TABLE IF NOT EXISTS `pin_report` (
  `seq` int(100) NOT NULL AUTO_INCREMENT,
  `pin_seq` int(100) NOT NULL,
  `pin_type` varchar(30) COLLATE utf8_bin NOT NULL,
  `pin_user_seq` int(100) NOT NULL,
  `reporter_seq` int(100) NOT NULL,
  `body` mediumtext COLLATE utf8_bin NOT NULL,
  `ip` varchar(30) COLLATE utf8_bin NOT NULL,
  `date_` datetime NOT NULL,
  PRIMARY KEY (`seq`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_bin AUTO_INCREMENT=3 ;

CREATE TABLE IF NOT EXISTS `user` (
  `seq` int(30) NOT NULL AUTO_INCREMENT,
  `email` varchar(30) COLLATE utf8_bin NOT NULL,
  `password` varchar(1000) COLLATE utf8_bin DEFAULT NULL,
  `name` varchar(30) COLLATE utf8_bin NOT NULL,
  `point` int(100) NOT NULL DEFAULT '0',
  `type` varchar(30) COLLATE utf8_bin NOT NULL,
  `id` varchar(30) COLLATE utf8_bin NOT NULL,
  `profile_image` varchar(1000) COLLATE utf8_bin NOT NULL,
  `thumbnail_image` varchar(1000) COLLATE utf8_bin NOT NULL,
  `date_` datetime NOT NULL,
  `ip` varchar(30) COLLATE utf8_bin NOT NULL,
  PRIMARY KEY (`seq`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_bin AUTO_INCREMENT=93 ;

CREATE TABLE IF NOT EXISTS `user_block` (
  `seq` int(100) NOT NULL AUTO_INCREMENT,
  `user_seq` int(100) NOT NULL,
  `block_user_seq` int(100) NOT NULL,
  `ip` varchar(30) COLLATE utf8_bin NOT NULL,
  `date_` datetime NOT NULL,
  PRIMARY KEY (`seq`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_bin AUTO_INCREMENT=3 ;
