Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28926606A684
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 15:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ETHCxnQi
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrWmq1cgRz30VQ;
	Sat, 19 Dec 2026 02:30:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::333"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797607803;
	cv=none; b=G0p8tJFISEcX0Lj35CGSb5+Z9+X25SgIQTqLskne6lQ5/AlZgT9ljdan+K5TsfkZ6/JpmHwEeFOzgkbjy/7Nz1V1QWBrfTvMzQV5K3nBi6xJ8OBuY/AuvQx/Lil0pw3+OdESS4tO0+mtm3F3/5RH/1gh87LfDZNvPkiFnL1VNHGCYmKRbmcETNZXbDe86Gs5gvBwcyFKIrTAjuOIG2W18QG/k5R8xNp+4MnkeZx9PBnLKjn2LxxThYGJl11hI6IQpTNfRqvAXgv4FhP+A7/DKH4UehJoKe3YMxgPN/K0AcXE6PvUH2ZcMTmCXmF9FvtfA5ggE1smiCpn0OWsxx58wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797607803; c=relaxed/relaxed;
	bh=9X7zKI6h/CTw0tI0G82/anyLV8lTznVFRWm7I9Z7XBo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=Y/fL7W2qzc1v11wERk+V7TVk8CSVHG9BqegoH08b39w/MdNI9rSPvpRG+H+Eg65k88HwpkW3yxbPIQZVr3a4aS8SObUZEpTulkInGuViunhj4j+dyYX7SZn+lppMTaLuUykvG9Qv/VJdUPL2ylfq7OaFkxiZoHGKvk+jFFrUGQAw1i4wfIRZwCzo8B/yV1oMfoR4T9ldknPwxKOg/RegOih1o1XYMLcZE1RaQz3VlZu2laKAccQ7gOeTcTnA5ioVy2zAjLPMCfN++Zix/pj5a9N6DzbZ0Xq7am5/GFgUR5BAVGDq0Gx16onhEyInhddmRXOVGgMZQ+A2nUw7nGR5wg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=baylibre.com; dkim=pass (2048-bit key; secure) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ETHCxnQi; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com; envelope-from=ukleinek@baylibre.com; receiver=lists.ozlabs.org) smtp.mailfrom=baylibre.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ETHCxnQi;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=baylibre.com (client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com; envelope-from=ukleinek@baylibre.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com [IPv6:2a00:1450:4864:20::333])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrWmg211nz3bVW
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 02:29:55 +1100 (AEDT)
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so15920655e9.1
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 07:29:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797607792; x=1798212592; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9X7zKI6h/CTw0tI0G82/anyLV8lTznVFRWm7I9Z7XBo=;
        b=ETHCxnQikVoiZbSyn+ouAAfTaI3KXhqc7bLdcjU6dg2amNWL1noxgIoSRKGAKiKb/g
         dpGeh3wVknR7RzKs7tAJ8DbEPa3I0n1V3sG841ehD1jav0BNtW4J7GIjJAjE4SQguOUm
         vDsZvZZgzAqGdfUbRKkyFhc20089fs2NtXG3be5Znrv/Nt8+rP8ciWgoWThrjA7rhk2P
         UKbdzzTGvdUq7CQQO757lj8HdTl/ZAjiFX3buKMDWu2iDK2/vOVK5/1JXoRi8lziLijv
         dxCtrw1T8iD5Ootp530iBiiEo8D2xbB1rJ6xQeXeIU9CamlKYBIbr47Qxo5u4pwn1iQh
         u4Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607792; x=1798212592;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9X7zKI6h/CTw0tI0G82/anyLV8lTznVFRWm7I9Z7XBo=;
        b=u0Q47H+p/MbHdXD7HlvBdP9jfsjSRNOOgceda5Kf1BsD2YYlZAAFnQd99nV/UOymXJ
         I1iCGaguyE8dAdaaTfPwWLoqhKsZ5LNbMaBQLeKp60oinj+w6MfM4YGqfzlMaBcGquoS
         0AS35Sgbkt5IdESMDXk+MmT0C+EJTPDlgHItxan6AGdxFxW6anhYaSlKYu9fGdtYuYAV
         OL3GenNndZexT8iAvwPiQJ2+zOGB+HwAgDRepKsMzemSwh5KQ95me5N88oMUe18IYFat
         A2ZVDA/ND82skzt//Jgv6ClVc7fNJTSES6i7VaJZO9FlPyYk9cJ5hXR2/ij0o/BWRoyt
         vBtA==
X-Forwarded-Encrypted: i=1; AL+hErFA3X2SYKeAxafdtsTkVCGHQpjtu4PebfB/s464935Z3+zT07CAD0SFalfsGsqfyjV5G7H9vECFJ73CmdA=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEoioAggpF/d08HNb2WkpZjvnVRb6izjajhmc1HfiASURpms2iq
	oGN2pwYoNifz250/4xOY/Savo3mZoWXjyVqBOJV2goj0G18PjQ/uXXvXw2/mnSo8ujk=
X-Gm-Gg: AZFdTZcUNogp5OWyZ4O7R4mQllC09MUhKgKryI9Jvr0cHGf0TGqz0+02EbT86B8VPR5
	DaJjHPLRAX5rrLBlnkB9sA8lrSsHEWsPxfzuhg7dTx4tH1pIXuS+6/E4mu6KHCCdIcTOFQZvxSv
	NelKiRVxJkV5zENwQqdjy+behZFx2rYxL6l5GQJ8DsFG72pNaeAeHOT4YyYm7J9blq5up5SfG6B
	UNaxGZjx4mx4oSYcrp2JMrKxeSq4I9Y5onZ65m2UuTcQQwj8VXcu8twQ9gazEE0w/ATita/hEud
	pzt1MOAYx6znMIlyy0UBIDA9luf56UZux6PRxCPvyDvPaEj14PFb+JGm7jrVBDTjT5INENipq/H
	prsmyBUYafqQsPoxO5lG2NVfmj8YqZtB9aqcm9vs5Iu10mo0cvK5icLYd4ZF1LFvFae4QKafjys
	gZkrM0eK7xXBQwRJ2+QH0O8PHRmcrg9cl3Zb6ophFjxhKrSA6YbEMjhRtDiQrlw+MvqBKEL016/
	kNUkxMG9epUtwOFNR2mJun9WeGfd7huw23AN0lNta+Oj3MEDGJb/Y2DAWDJrLqUso38+m91bifl
	2AmWXBMB48Kio7TlV6UhzIQmAmpvGYMhE7/tZzEVCMBPIHyzCy4aLWRsemnZK50EjncCeT4gkU0
	PsPzGc6ZP8x47RQua2iLytay/lWFjCtS2o+9HAg==
X-Received: by 2002:a05:600c:4686:b0:4bc:1bdd:f603 with SMTP id 5b1f17b1804b1-4bd9e0b0472mr104582975e9.11.1797607790310;
        Fri, 18 Dec 2026 07:29:50 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e75a6sm20417255f8f.52.2026.12.18.07.29.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:29:49 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Ethan Jimmy <duhxu0@gmail.com>,
	Jean Delvare <jdelvare@suse.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Aleksa Savic <savicaleksa83@gmail.com>,
	Jack Doan <me@jackdoan.com>,
	George Joseph <george.joseph@fairview5.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Eugene Shalygin <eugene.shalygin@gmail.com>,
	Luca Tettamanti <kronos.it@gmail.com>,
	Ed Brindley <kernel@maidavale.org>,
	Denis Pauk <pauk.denis@gmail.com>,
	Javier Carrasco <javier.carrasco.cruz@gmail.com>,
	Marius Zachmann <mail@mariuszachmann.de>,
	Wilken Gottwalt <wilken.gottwalt@posteo.net>,
	=?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>,
	Juerg Haefliger <juergh@proton.me>,
	Marius Cristea <marius.cristea@microchip.com>,
	Kevin Jia <kjia@nexthop.ai>,
	Cryolitia PukNgae <cryolitia@uniontech.com>,
	Tim Harvey <tharvey@gateworks.com>,
	Jean-Marie Verdun <verdun@hpe.com>,
	Nick Hawkins <nick.hawkins@hpe.com>,
	Nikita Dubrovskih <testname142@gmail.com>,
	James Seo <james@equiv.tech>,
	Andre Werner <andre.werner@systec-electronic.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Brett Creeley <brett.creeley@amd.com>,
	=?utf-8?q?Carsten_Spie=C3=9F?= <mail@carsten-spiess.de>,
	Robert Marko <robert.marko@sartura.hr>,
	Guillaume Ligneul <guillaume.ligneul@gmail.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Richard Fitzgerald <rf@opensource.cirrus.com>,
	=?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Victor Duicu <victor.duicu@microchip.com>,
	Zev Weiss <zev@bewilderbeest.net>,
	Ban Feng <kcfeng0@nuvoton.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Jonas Malaco <jonas@protocubo.io>,
	Ninad Palsule <ninad@linux.ibm.com>,
	Abdurrahman Hussain <abdurrahman@nexthop.ai>,
	Vasileios Amoiridis <vasileios.amoiridis@cern.ch>,
	Leo Yang <leo.yang.sy0@gmail.com>,
	Cedric Encarnacion <cedricjustine.encarnacion@analog.com>,
	Delphine CC Chiu <Delphine_CC_Chiu@Wiwynn.com>,
	Sanman Pradhan <psanman@juniper.net>,
	Noah Wang <noahwang.wang@outlook.com>,
	Wensheng Wang <wenswang@yeah.net>,
	Yuxi Wang <Yuxi.Wang@monolithicpower.com>,
	Cosmo Chou <chou.cosmo@gmail.com>,
	Saravanan Sekar <sravanhome@gmail.com>,
	Vincent Jardin <vjardin@free.fr>,
	Charles Hsu <hsu.yungteng@gmail.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Duke Du <dukedu83@gmail.com>,
	=?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Benedikt Niedermayr <benedikt.niedermayr@siemens.com>,
	Michael Walle <mwalle@kernel.org>,
	Steen Hegelund <Steen.Hegelund@microchip.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com,
	Changhuang Liang <changhuang.liang@starfivetech.com>,
	Maximilian Luz <luzmaximilian@gmail.com>,
	Ivor Wanders <ivor@iwanders.net>,
	Eric Tremblay <etremblay@distech-controls.com>,
	Luka Perkov <luka.perkov@sartura.hr>,
	Igor Reznichenko <igor@reznichenko.net>,
	Roger Lucas <vt8231@hiddenengine.co.uk>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-hwmon@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linuxppc-dev@lists.ozlabs.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	openbmc@lists.ozlabs.org,
	arm-scmi@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH 20/20] hwmon: Unify style of various *_device_id arrays
Date: Fri, 18 Dec 2026 16:28:16 +0100
Message-ID:  <4c9cb6e8319214ec2602188995f56b0a6ab60eb6.1797606280.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
References: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=222757; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=66RnioGjwBwwqRJhIJuj4eqY/sbSKA4gCe+APAHdebA=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrJVE/K7NTsCSZPkqNK8WEzVXMBYNPJo/7k1OH+ YpsT6yhIu+JATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayVRPwAKCRCPgPtYfRL+ TusxB/48aB8NwCZdFjpxXDFGzXIGRJRxWttZgFs7Oe45FqCNq3vBeDprmW0mtvQVZgGd/LMbI/b GarvNhokLMjhxuLGNOKtgRz8EaL7gNv6WVyutqgQqNpUu91bkmoNEhNT2x6g7M5wcM30Eve0qI5 4tm3HtcTQ9v8jLeDrpZ2mK6jBAdLwuoUuq18c2ckXW3uJc5mmkCkLFDhf+Ek8LxBO4PZKFCink3 WSFdS2GTsOtDU0m6v0a9D1b9n8q+bVh6qmatmvqqM1Z2Uz+tIiQHQgNcDw81IH0pu4uTZ9BuJSH EXHxZVZIMZe2Zijpger1vXqmTsSTtY3inIAretFEK5NqaWj2
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Align all the arrays of *_device_id to the most common style used in the
whole tree. That is:

 - Use a space after the opening { and before the closing } in a struct
   initializer. A single space for an otherwise empty initializer.
 - Use a comma after a member initializer unless the closing } is on
   the same line
 - Put individual member initializers on their own line if there is more
   than one in a single struct and use tabs to indent these
 - No comma after the list terminator
 - Put the MODULE_DEVICE_TABLE() macro directly after the arrays

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hwmon/acer-aspire14-ec.c       |   2 +-
 drivers/hwmon/ad7314.c                 |  13 +-
 drivers/hwmon/ad7414.c                 |   2 +-
 drivers/hwmon/ad7418.c                 |  26 +-
 drivers/hwmon/adc128d818.c             |   2 +-
 drivers/hwmon/adcxx.c                  |  19 +-
 drivers/hwmon/adm1025.c                |   9 +-
 drivers/hwmon/adm1031.c                |   9 +-
 drivers/hwmon/adm1177.c                |   2 +-
 drivers/hwmon/adm9240.c                |  13 +-
 drivers/hwmon/ads7828.c                |  15 +-
 drivers/hwmon/adt7310.c                |   2 +-
 drivers/hwmon/adt7462.c                |   2 +-
 drivers/hwmon/adt7475.c                |  27 +-
 drivers/hwmon/aht10.c                  |  29 +-
 drivers/hwmon/amc6821.c                |   1 -
 drivers/hwmon/aquacomputer_d5next.c    |   1 -
 drivers/hwmon/as370-hwmon.c            |   2 +-
 drivers/hwmon/asc7621.c                |  10 +-
 drivers/hwmon/aspeed-g6-pwm-tach.c     |   2 +-
 drivers/hwmon/aspeed-pwm-tacho.c       |   6 +-
 drivers/hwmon/asus-ec-sensors.c        |   5 +-
 drivers/hwmon/asus_atk0110.c           |   4 +-
 drivers/hwmon/asus_rog_ryujin.c        |  27 +-
 drivers/hwmon/asus_wmi_sensors.c       |   2 +-
 drivers/hwmon/chipcap2.c               |   2 +-
 drivers/hwmon/corsair-cpro.c           |   2 +-
 drivers/hwmon/corsair-psu.c            |   2 +-
 drivers/hwmon/dell-smm-hwmon.c         |   1 -
 drivers/hwmon/dme1737.c                |   9 +-
 drivers/hwmon/ds1621.c                 |  21 +-
 drivers/hwmon/eic7700-pvt.c            |   2 +-
 drivers/hwmon/emc1403.c                |  66 +++--
 drivers/hwmon/emc1812.c                |  31 +-
 drivers/hwmon/emc2305.c                |   4 +-
 drivers/hwmon/fs1603.c                 |  54 ++--
 drivers/hwmon/fschmd.c                 |  29 +-
 drivers/hwmon/g762.c                   |   2 +-
 drivers/hwmon/gigabyte_waterforce.c    |   1 -
 drivers/hwmon/gpd-fan.c                |  11 +-
 drivers/hwmon/gpio-fan.c               |   4 +-
 drivers/hwmon/gsc-hwmon.c              |   4 +-
 drivers/hwmon/gxp-fan-ctrl.c           |   4 +-
 drivers/hwmon/hih6130.c                |   2 +-
 drivers/hwmon/honor-fmi.c              |   2 +-
 drivers/hwmon/hp-wmi-sensors.c         |   2 +-
 drivers/hwmon/hs3001.c                 |   5 +-
 drivers/hwmon/i5500_temp.c             |   1 -
 drivers/hwmon/ibmpowernv.c             |   4 +-
 drivers/hwmon/iio_hwmon.c              |   2 +-
 drivers/hwmon/ina209.c                 |   2 +-
 drivers/hwmon/ina238.c                 |  37 ++-
 drivers/hwmon/ina2xx.c                 |  61 ++--
 drivers/hwmon/ina3221.c                |   2 +-
 drivers/hwmon/ionic-hwmon.c            |   4 +-
 drivers/hwmon/isl28022.c               |   2 +-
 drivers/hwmon/jc42.c                   |   2 +-
 drivers/hwmon/kbatt.c                  |   2 +-
 drivers/hwmon/kfan.c                   |   2 +-
 drivers/hwmon/lan966x-hwmon.c          |   2 +-
 drivers/hwmon/lan969x-fan.c            |   2 +-
 drivers/hwmon/lenovo-ec-sensors.c      |   2 +-
 drivers/hwmon/lm63.c                   |  27 +-
 drivers/hwmon/lm70.c                   |  29 +-
 drivers/hwmon/lm73.c                   |   3 +-
 drivers/hwmon/lm75.c                   | 201 ++++++++-----
 drivers/hwmon/lm78.c                   |   9 +-
 drivers/hwmon/lm83.c                   |   9 +-
 drivers/hwmon/lm85.c                   |  75 +++--
 drivers/hwmon/lm87.c                   |   2 +-
 drivers/hwmon/lm90.c                   | 257 +++++++++++------
 drivers/hwmon/lm92.c                   |   9 +-
 drivers/hwmon/lm95234.c                |   9 +-
 drivers/hwmon/lm95245.c                |   2 +-
 drivers/hwmon/lochnagar-hwmon.c        |   2 +-
 drivers/hwmon/ltc2945.c                |   1 -
 drivers/hwmon/ltc2947-core.c           |   2 +-
 drivers/hwmon/ltc4151.c                |   2 +-
 drivers/hwmon/ltc4222.c                |   1 -
 drivers/hwmon/ltc4260.c                |   1 -
 drivers/hwmon/ltc4261.c                |   1 -
 drivers/hwmon/ltc4282.c                |   2 +-
 drivers/hwmon/ltq-cputemp.c            |   2 +-
 drivers/hwmon/macsmc-hwmon.c           |   2 +-
 drivers/hwmon/max1111.c                |  19 +-
 drivers/hwmon/max16065.c               |  26 +-
 drivers/hwmon/max1619.c                |   5 +-
 drivers/hwmon/max1668.c                |  13 +-
 drivers/hwmon/max31730.c               |   2 +-
 drivers/hwmon/max31760.c               |   2 +-
 drivers/hwmon/max31827.c               |  19 +-
 drivers/hwmon/max6639.c                |   5 +-
 drivers/hwmon/max6650.c                |  15 +-
 drivers/hwmon/max6697.c                |  63 +++--
 drivers/hwmon/mc13783-adc.c            |   5 +-
 drivers/hwmon/mc34vr500.c              |   2 +-
 drivers/hwmon/mcp3021.c                |  18 +-
 drivers/hwmon/mcp9982.c                |  41 ++-
 drivers/hwmon/nct6775-i2c.c            | 108 +++++--
 drivers/hwmon/nct7363.c                |   4 +-
 drivers/hwmon/npcm750-pwm-fan.c        |  11 +-
 drivers/hwmon/nsa320-hwmon.c           |   4 +-
 drivers/hwmon/ntc_thermistor.c         |  84 +++---
 drivers/hwmon/nzxt-kraken2.c           |   1 -
 drivers/hwmon/nzxt-kraken3.c           |   1 -
 drivers/hwmon/nzxt-smart2.c            |   5 +-
 drivers/hwmon/occ/p8_i2c.c             |   2 +-
 drivers/hwmon/occ/p9_sbe.c             |   2 +-
 drivers/hwmon/pmbus/acbel-fsg032.c     |   2 +-
 drivers/hwmon/pmbus/adm1275.c          |  73 +++--
 drivers/hwmon/pmbus/adp1050.c          |  38 ++-
 drivers/hwmon/pmbus/aps-379.c          |   2 +-
 drivers/hwmon/pmbus/bel-pfe.c          |  10 +-
 drivers/hwmon/pmbus/bpa-rs600.c        |  11 +-
 drivers/hwmon/pmbus/crps.c             |   2 +-
 drivers/hwmon/pmbus/d1u74t.c           |   4 +-
 drivers/hwmon/pmbus/dps920ab.c         |   5 +-
 drivers/hwmon/pmbus/e50sn12051.c       |   2 +-
 drivers/hwmon/pmbus/fs1412.c           |  18 +-
 drivers/hwmon/pmbus/fsp-3y.c           |   9 +-
 drivers/hwmon/pmbus/hac300s.c          |   2 +-
 drivers/hwmon/pmbus/ibm-cffps.c        |  21 +-
 drivers/hwmon/pmbus/ina233.c           |   2 +-
 drivers/hwmon/pmbus/inspur-ipsps.c     |   2 +-
 drivers/hwmon/pmbus/ir35221.c          |   1 -
 drivers/hwmon/pmbus/ir36021.c          |   2 +-
 drivers/hwmon/pmbus/ir38064.c          |   3 +-
 drivers/hwmon/pmbus/irps5401.c         |   1 -
 drivers/hwmon/pmbus/isl68137.c         | 373 +++++++++++++++++++------
 drivers/hwmon/pmbus/lm25066.c          |  44 ++-
 drivers/hwmon/pmbus/lt3074.c           |   2 +-
 drivers/hwmon/pmbus/lt7182s.c          |   2 +-
 drivers/hwmon/pmbus/ltc2978.c          | 133 ++++++---
 drivers/hwmon/pmbus/ltc4286.c          |   4 +-
 drivers/hwmon/pmbus/lx1308.c           |   1 -
 drivers/hwmon/pmbus/max16064.c         |   1 -
 drivers/hwmon/pmbus/max16601.c         |  17 +-
 drivers/hwmon/pmbus/max20730.c         |  37 ++-
 drivers/hwmon/pmbus/max20751.c         |  21 +-
 drivers/hwmon/pmbus/max20826.c         |  42 ++-
 drivers/hwmon/pmbus/max20860a.c        |   4 +-
 drivers/hwmon/pmbus/max31785.c         |   3 +-
 drivers/hwmon/pmbus/max34440.c         |  49 +++-
 drivers/hwmon/pmbus/max8688.c          |   1 -
 drivers/hwmon/pmbus/mp2856.c           |  21 +-
 drivers/hwmon/pmbus/mp2888.c           |   5 +-
 drivers/hwmon/pmbus/mp2891.c           |   4 +-
 drivers/hwmon/pmbus/mp2925.c           |   6 +-
 drivers/hwmon/pmbus/mp29502.c          |   4 +-
 drivers/hwmon/pmbus/mp2975.c           |  28 +-
 drivers/hwmon/pmbus/mp2985.c           |   6 +-
 drivers/hwmon/pmbus/mp2993.c           |   4 +-
 drivers/hwmon/pmbus/mp5023.c           |   5 +-
 drivers/hwmon/pmbus/mp5920.c           |   1 -
 drivers/hwmon/pmbus/mp5926.c           |   2 +-
 drivers/hwmon/pmbus/mp5990.c           |  20 +-
 drivers/hwmon/pmbus/mp9941.c           |   4 +-
 drivers/hwmon/pmbus/mp9945.c           |   6 +-
 drivers/hwmon/pmbus/mpq7932.c          |  11 +-
 drivers/hwmon/pmbus/mpq82d00.c         |   8 +-
 drivers/hwmon/pmbus/mpq8646.c          |   4 +-
 drivers/hwmon/pmbus/mpq8785.c          |  36 ++-
 drivers/hwmon/pmbus/pim4328.c          |  33 ++-
 drivers/hwmon/pmbus/pli1209bc.c        |   3 +-
 drivers/hwmon/pmbus/pm6764tr.c         |   4 +-
 drivers/hwmon/pmbus/pmbus.c            | 134 ++++++---
 drivers/hwmon/pmbus/pxe1610.c          |   1 -
 drivers/hwmon/pmbus/q54sj108a2.c       |  29 +-
 drivers/hwmon/pmbus/sq24860.c          |   4 +-
 drivers/hwmon/pmbus/stef48h28.c        |   4 +-
 drivers/hwmon/pmbus/tda38640.c         |   4 +-
 drivers/hwmon/pmbus/tda38740.c         |  12 +-
 drivers/hwmon/pmbus/tps25990.c         |  22 +-
 drivers/hwmon/pmbus/tps40422.c         |   1 -
 drivers/hwmon/pmbus/tps53679.c         |  89 ++++--
 drivers/hwmon/pmbus/tps546d24.c        |   4 +-
 drivers/hwmon/pmbus/ucd9000.c          |  45 ++-
 drivers/hwmon/pmbus/ucd9200.c          |  51 ++--
 drivers/hwmon/pmbus/vt7505.c           |  26 +-
 drivers/hwmon/pmbus/xdp710.c           |   2 +-
 drivers/hwmon/pmbus/xdp720.c           |  20 +-
 drivers/hwmon/pmbus/xdpe12284.c        |   9 +-
 drivers/hwmon/pmbus/xdpe152c4.c        |   7 +-
 drivers/hwmon/pmbus/xdpe1a2g7b.c       |   3 +-
 drivers/hwmon/pmbus/zl6100.c           |  89 ++++--
 drivers/hwmon/powerz.c                 |   1 -
 drivers/hwmon/powr1220.c               |  10 +-
 drivers/hwmon/prom21-xhci.c            |   2 +-
 drivers/hwmon/pt5161l.c                |   2 +-
 drivers/hwmon/pwm-fan.c                |   4 +-
 drivers/hwmon/scmi-hwmon.c             |   2 +-
 drivers/hwmon/scpi-hwmon.c             |  11 +-
 drivers/hwmon/sg2042-mcu.c             |   2 +-
 drivers/hwmon/sht15.c                  |   2 +-
 drivers/hwmon/sht3x.c                  |  23 +-
 drivers/hwmon/sht4x.c                  |  18 +-
 drivers/hwmon/shtc1.c                  |  13 +-
 drivers/hwmon/simatic-ipc-ec-sensors.c |   3 +-
 drivers/hwmon/sis5595.c                |   1 -
 drivers/hwmon/sl28cpld-hwmon.c         |   2 +-
 drivers/hwmon/sparx5-temp.c            |   2 +-
 drivers/hwmon/spd5118.c                |   2 +-
 drivers/hwmon/starfive-pwm-fan.c       |   2 +-
 drivers/hwmon/stts751.c                |   5 +-
 drivers/hwmon/surface_fan.c            |   2 +-
 drivers/hwmon/surface_temp.c           |   2 +-
 drivers/hwmon/tc654.c                  |   1 -
 drivers/hwmon/thmc50.c                 |   9 +-
 drivers/hwmon/tmp102.c                 |   2 +-
 drivers/hwmon/tmp103.c                 |   2 +-
 drivers/hwmon/tmp108.c                 |  28 +-
 drivers/hwmon/tmp401.c                 |  33 ++-
 drivers/hwmon/tmp421.c                 |  33 ++-
 drivers/hwmon/tmp464.c                 |  15 +-
 drivers/hwmon/tmp513.c                 |  18 +-
 drivers/hwmon/tps23861.c               |   4 +-
 drivers/hwmon/tsc1641.c                |   2 +-
 drivers/hwmon/ultra45_env.c            |   2 +-
 drivers/hwmon/vt8231.c                 |   1 -
 drivers/hwmon/w83773g.c                |   5 +-
 drivers/hwmon/w83781d.c                |  19 +-
 drivers/hwmon/w83795.c                 |   9 +-
 drivers/hwmon/xgene-hwmon.c            |   4 +-
 223 files changed, 2573 insertions(+), 1164 deletions(-)

diff --git a/drivers/hwmon/acer-aspire14-ec.c b/drivers/hwmon/acer-aspire14-ec.c
index 58a60f1c6d4d..e58309194bd5 100644
--- a/drivers/hwmon/acer-aspire14-ec.c
+++ b/drivers/hwmon/acer-aspire14-ec.c
@@ -223,7 +223,7 @@ static int acer_aspire14_reset_resume(struct hid_device *hdev)
 
 static const struct hid_device_id acer_aspire14_id_table[] = {
 	{ HID_I2C_DEVICE(ACER_ASPIRE14_VID, ACER_ASPIRE14_PID) },
-	{}
+	{ }
 };
 
 static struct hid_driver acer_aspire14_driver = {
diff --git a/drivers/hwmon/ad7314.c b/drivers/hwmon/ad7314.c
index b8bce8b69aa0..ad8056614de8 100644
--- a/drivers/hwmon/ad7314.c
+++ b/drivers/hwmon/ad7314.c
@@ -122,9 +122,16 @@ static int ad7314_probe(struct spi_device *spi_dev)
 }
 
 static const struct spi_device_id ad7314_id[] = {
-	{ .name = "adt7301", .driver_data = adt7301 },
-	{ .name = "adt7302", .driver_data = adt7302 },
-	{ .name = "ad7314", .driver_data = ad7314 },
+	{
+		.name = "adt7301",
+		.driver_data = adt7301,
+	}, {
+		.name = "adt7302",
+		.driver_data = adt7302,
+	}, {
+		.name = "ad7314",
+		.driver_data = ad7314,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, ad7314_id);
diff --git a/drivers/hwmon/ad7414.c b/drivers/hwmon/ad7414.c
index b007c97b7e6b..cc0b4c710e03 100644
--- a/drivers/hwmon/ad7414.c
+++ b/drivers/hwmon/ad7414.c
@@ -212,7 +212,7 @@ MODULE_DEVICE_TABLE(i2c, ad7414_id);
 
 static const struct of_device_id ad7414_of_match[] = {
 	{ .compatible = "ad,ad7414" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ad7414_of_match);
 
diff --git a/drivers/hwmon/ad7418.c b/drivers/hwmon/ad7418.c
index b27e311c9dd1..3dd37a7df453 100644
--- a/drivers/hwmon/ad7418.c
+++ b/drivers/hwmon/ad7418.c
@@ -281,17 +281,31 @@ static int ad7418_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id ad7418_id[] = {
-	{ .name = "ad7416", .driver_data = ad7416 },
-	{ .name = "ad7417", .driver_data = ad7417 },
-	{ .name = "ad7418", .driver_data = ad7418 },
+	{
+		.name = "ad7416",
+		.driver_data = ad7416,
+	}, {
+		.name = "ad7417",
+		.driver_data = ad7417,
+	}, {
+		.name = "ad7418",
+		.driver_data = ad7418,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, ad7418_id);
 
 static const struct of_device_id ad7418_dt_ids[] = {
-	{ .compatible = "adi,ad7416", .data = (void *)ad7416, },
-	{ .compatible = "adi,ad7417", .data = (void *)ad7417, },
-	{ .compatible = "adi,ad7418", .data = (void *)ad7418, },
+	{
+		.compatible = "adi,ad7416",
+		.data = (void *)ad7416,
+	}, {
+		.compatible = "adi,ad7417",
+		.data = (void *)ad7417,
+	}, {
+		.compatible = "adi,ad7418",
+		.data = (void *)ad7418,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(of, ad7418_dt_ids);
diff --git a/drivers/hwmon/adc128d818.c b/drivers/hwmon/adc128d818.c
index d539cb64e125..7fd7befde028 100644
--- a/drivers/hwmon/adc128d818.c
+++ b/drivers/hwmon/adc128d818.c
@@ -488,7 +488,7 @@ MODULE_DEVICE_TABLE(i2c, adc128_id);
 
 static const struct of_device_id adc128_of_match[] = {
 	{ .compatible = "ti,adc128d818" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, adc128_of_match);
 
diff --git a/drivers/hwmon/adcxx.c b/drivers/hwmon/adcxx.c
index d5fb2a51bd7b..b672f6336aae 100644
--- a/drivers/hwmon/adcxx.c
+++ b/drivers/hwmon/adcxx.c
@@ -207,11 +207,20 @@ static void adcxx_remove(struct spi_device *spi)
 }
 
 static const struct spi_device_id adcxx_ids[] = {
-	{ .name = "adcxx1s", .driver_data = 1 },
-	{ .name = "adcxx2s", .driver_data = 2 },
-	{ .name = "adcxx4s", .driver_data = 4 },
-	{ .name = "adcxx8s", .driver_data = 8 },
-	{ },
+	{
+		.name = "adcxx1s",
+		.driver_data = 1,
+	}, {
+		.name = "adcxx2s",
+		.driver_data = 2,
+	}, {
+		.name = "adcxx4s",
+		.driver_data = 4,
+	}, {
+		.name = "adcxx8s",
+		.driver_data = 8,
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(spi, adcxx_ids);
 
diff --git a/drivers/hwmon/adm1025.c b/drivers/hwmon/adm1025.c
index 33a2b60a40a3..442797fcda7b 100644
--- a/drivers/hwmon/adm1025.c
+++ b/drivers/hwmon/adm1025.c
@@ -549,8 +549,13 @@ static int adm1025_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id adm1025_id[] = {
-	{ .name = "adm1025", .driver_data = adm1025 },
-	{ .name = "ne1619", .driver_data = ne1619 },
+	{
+		.name = "adm1025",
+		.driver_data = adm1025,
+	}, {
+		.name = "ne1619",
+		.driver_data = ne1619,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, adm1025_id);
diff --git a/drivers/hwmon/adm1031.c b/drivers/hwmon/adm1031.c
index 301bd1f05dcc..6d2621bc1d0b 100644
--- a/drivers/hwmon/adm1031.c
+++ b/drivers/hwmon/adm1031.c
@@ -1055,8 +1055,13 @@ static int adm1031_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id adm1031_id[] = {
-	{ .name = "adm1030", .driver_data = adm1030 },
-	{ .name = "adm1031", .driver_data = adm1031 },
+	{
+		.name = "adm1030",
+		.driver_data = adm1030,
+	}, {
+		.name = "adm1031",
+		.driver_data = adm1031,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, adm1031_id);
diff --git a/drivers/hwmon/adm1177.c b/drivers/hwmon/adm1177.c
index 7e266d6cc56a..c0023e73c25a 100644
--- a/drivers/hwmon/adm1177.c
+++ b/drivers/hwmon/adm1177.c
@@ -253,7 +253,7 @@ MODULE_DEVICE_TABLE(i2c, adm1177_id);
 
 static const struct of_device_id adm1177_dt_ids[] = {
 	{ .compatible = "adi,adm1177" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, adm1177_dt_ids);
 
diff --git a/drivers/hwmon/adm9240.c b/drivers/hwmon/adm9240.c
index 7d9922046088..8bd957c6ef85 100644
--- a/drivers/hwmon/adm9240.c
+++ b/drivers/hwmon/adm9240.c
@@ -794,9 +794,16 @@ static int adm9240_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id adm9240_id[] = {
-	{ .name = "adm9240", .driver_data = adm9240 },
-	{ .name = "ds1780", .driver_data = ds1780 },
-	{ .name = "lm81", .driver_data = lm81 },
+	{
+		.name = "adm9240",
+		.driver_data = adm9240,
+	}, {
+		.name = "ds1780",
+		.driver_data = ds1780,
+	}, {
+		.name = "lm81",
+		.driver_data = lm81,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, adm9240_id);
diff --git a/drivers/hwmon/ads7828.c b/drivers/hwmon/ads7828.c
index c7764ed52b6b..a556d30976d3 100644
--- a/drivers/hwmon/ads7828.c
+++ b/drivers/hwmon/ads7828.c
@@ -168,8 +168,13 @@ static int ads7828_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id ads7828_device_ids[] = {
-	{ .name = "ads7828", .driver_data = ads7828 },
-	{ .name = "ads7830", .driver_data = ads7830 },
+	{
+		.name = "ads7828",
+		.driver_data = ads7828,
+	}, {
+		.name = "ads7830",
+		.driver_data = ads7830,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, ads7828_device_ids);
@@ -177,13 +182,13 @@ MODULE_DEVICE_TABLE(i2c, ads7828_device_ids);
 static const struct of_device_id ads7828_of_match[] = {
 	{
 		.compatible = "ti,ads7828",
-		.data = (void *)ads7828
+		.data = (void *)ads7828,
 	},
 	{
 		.compatible = "ti,ads7830",
-		.data = (void *)ads7830
+		.data = (void *)ads7830,
 	},
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ads7828_of_match);
 
diff --git a/drivers/hwmon/adt7310.c b/drivers/hwmon/adt7310.c
index cdcbe935d606..e40d0f0b3bc3 100644
--- a/drivers/hwmon/adt7310.c
+++ b/drivers/hwmon/adt7310.c
@@ -145,7 +145,7 @@ static int adt7310_spi_probe(struct spi_device *spi)
 static const struct spi_device_id adt7310_id[] = {
 	{ .name = "adt7310" },
 	{ .name = "adt7320" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(spi, adt7310_id);
 
diff --git a/drivers/hwmon/adt7462.c b/drivers/hwmon/adt7462.c
index 4d4a472983b4..429772ae0ee6 100644
--- a/drivers/hwmon/adt7462.c
+++ b/drivers/hwmon/adt7462.c
@@ -1817,7 +1817,7 @@ MODULE_DEVICE_TABLE(i2c, adt7462_id);
 
 static const struct of_device_id adt7462_of_match[] = {
 	{ .compatible = "onnn,adt7462" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, adt7462_of_match);
 
diff --git a/drivers/hwmon/adt7475.c b/drivers/hwmon/adt7475.c
index cd1ce846e2fd..39c610cc96b6 100644
--- a/drivers/hwmon/adt7475.c
+++ b/drivers/hwmon/adt7475.c
@@ -166,10 +166,19 @@ static const unsigned short normal_i2c[] = { 0x2c, 0x2d, 0x2e, I2C_CLIENT_END };
 enum chips { adt7473, adt7475, adt7476, adt7490 };
 
 static const struct i2c_device_id adt7475_id[] = {
-	{ .name = "adt7473", .driver_data = adt7473 },
-	{ .name = "adt7475", .driver_data = adt7475 },
-	{ .name = "adt7476", .driver_data = adt7476 },
-	{ .name = "adt7490", .driver_data = adt7490 },
+	{
+		.name = "adt7473",
+		.driver_data = adt7473,
+	}, {
+		.name = "adt7475",
+		.driver_data = adt7475,
+	}, {
+		.name = "adt7476",
+		.driver_data = adt7476,
+	}, {
+		.name = "adt7490",
+		.driver_data = adt7490,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, adt7475_id);
@@ -177,21 +186,21 @@ MODULE_DEVICE_TABLE(i2c, adt7475_id);
 static const struct of_device_id adt7475_of_match[] = {
 	{
 		.compatible = "adi,adt7473",
-		.data = (void *)adt7473
+		.data = (void *)adt7473,
 	},
 	{
 		.compatible = "adi,adt7475",
-		.data = (void *)adt7475
+		.data = (void *)adt7475,
 	},
 	{
 		.compatible = "adi,adt7476",
-		.data = (void *)adt7476
+		.data = (void *)adt7476,
 	},
 	{
 		.compatible = "adi,adt7490",
-		.data = (void *)adt7490
+		.data = (void *)adt7490,
 	},
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, adt7475_of_match);
 
diff --git a/drivers/hwmon/aht10.c b/drivers/hwmon/aht10.c
index 1a7580bf18b7..a5c8724830f0 100644
--- a/drivers/hwmon/aht10.c
+++ b/drivers/hwmon/aht10.c
@@ -55,20 +55,33 @@
 enum aht10_variant { aht10, aht20, dht20};
 
 static const struct i2c_device_id aht10_id[] = {
-	{ .name = "aht10", .driver_data = aht10 },
-	{ .name = "aht20", .driver_data = aht20 },
-	{ .name = "dht20", .driver_data = dht20 },
+	{
+		.name = "aht10",
+		.driver_data = aht10,
+	}, {
+		.name = "aht20",
+		.driver_data = aht20,
+	}, {
+		.name = "dht20",
+		.driver_data = dht20,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, aht10_id);
 
 static const struct of_device_id aht10_of_match[] = {
-	{ .compatible = "aosong,aht10", .data = (void *)aht10 },
-	{ .compatible = "aosong,aht20", .data = (void *)aht20 },
-	{ .compatible = "aosong,dht20", .data = (void *)dht20 },
-	{}
+	{
+		.compatible = "aosong,aht10",
+		.data = (void *)aht10,
+	}, {
+		.compatible = "aosong,aht20",
+		.data = (void *)aht20,
+	}, {
+		.compatible = "aosong,dht20",
+		.data = (void *)dht20,
+	},
+	{ }
 };
-
 MODULE_DEVICE_TABLE(of, aht10_of_match);
 
 /**
diff --git a/drivers/hwmon/amc6821.c b/drivers/hwmon/amc6821.c
index 85f7354e76c7..2c455137ab17 100644
--- a/drivers/hwmon/amc6821.c
+++ b/drivers/hwmon/amc6821.c
@@ -1086,7 +1086,6 @@ static const struct i2c_device_id amc6821_id[] = {
 	{ .name = "amc6821" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, amc6821_id);
 
 static const struct of_device_id amc6821_of_match[] = {
diff --git a/drivers/hwmon/aquacomputer_d5next.c b/drivers/hwmon/aquacomputer_d5next.c
index a0f6a7e9998b..533637797425 100644
--- a/drivers/hwmon/aquacomputer_d5next.c
+++ b/drivers/hwmon/aquacomputer_d5next.c
@@ -2018,7 +2018,6 @@ static const struct hid_device_id aqc_table[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_AQUACOMPUTER, USB_PRODUCT_ID_HIGHFLOW) },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(hid, aqc_table);
 
 static struct hid_driver aqc_driver = {
diff --git a/drivers/hwmon/as370-hwmon.c b/drivers/hwmon/as370-hwmon.c
index e8151a4a2e0d..45754acc020e 100644
--- a/drivers/hwmon/as370-hwmon.c
+++ b/drivers/hwmon/as370-hwmon.c
@@ -117,7 +117,7 @@ static int as370_hwmon_probe(struct platform_device *pdev)
 
 static const struct of_device_id as370_hwmon_match[] = {
 	{ .compatible = "syna,as370-hwmon" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, as370_hwmon_match);
 
diff --git a/drivers/hwmon/asc7621.c b/drivers/hwmon/asc7621.c
index e75b68c6f5b6..1f7856a343d9 100644
--- a/drivers/hwmon/asc7621.c
+++ b/drivers/hwmon/asc7621.c
@@ -1180,11 +1180,15 @@ static void asc7621_remove(struct i2c_client *client)
 }
 
 static const struct i2c_device_id asc7621_id[] = {
-	{ .name = "asc7621", .driver_data = asc7621 },
-	{ .name = "asc7621a", .driver_data = asc7621a },
+	{
+		.name = "asc7621",
+		.driver_data = asc7621,
+	}, {
+		.name = "asc7621a",
+		.driver_data = asc7621a,
+	},
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, asc7621_id);
 
 static struct i2c_driver asc7621_driver = {
diff --git a/drivers/hwmon/aspeed-g6-pwm-tach.c b/drivers/hwmon/aspeed-g6-pwm-tach.c
index 0d3e10b34a80..d78fa98fcff9 100644
--- a/drivers/hwmon/aspeed-g6-pwm-tach.c
+++ b/drivers/hwmon/aspeed-g6-pwm-tach.c
@@ -527,7 +527,7 @@ static const struct of_device_id aspeed_pwm_tach_match[] = {
 	{
 		.compatible = "aspeed,ast2700-pwm-tach",
 	},
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, aspeed_pwm_tach_match);
 
diff --git a/drivers/hwmon/aspeed-pwm-tacho.c b/drivers/hwmon/aspeed-pwm-tacho.c
index 4b3ccab0cd87..b657c25e94ad 100644
--- a/drivers/hwmon/aspeed-pwm-tacho.c
+++ b/drivers/hwmon/aspeed-pwm-tacho.c
@@ -970,9 +970,9 @@ static int aspeed_pwm_tacho_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id of_pwm_tacho_match_table[] = {
-	{ .compatible = "aspeed,ast2400-pwm-tacho", },
-	{ .compatible = "aspeed,ast2500-pwm-tacho", },
-	{},
+	{ .compatible = "aspeed,ast2400-pwm-tacho" },
+	{ .compatible = "aspeed,ast2500-pwm-tacho" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, of_pwm_tacho_match_table);
 
diff --git a/drivers/hwmon/asus-ec-sensors.c b/drivers/hwmon/asus-ec-sensors.c
index d0c01b825377..029d8a5bf334 100644
--- a/drivers/hwmon/asus-ec-sensors.c
+++ b/drivers/hwmon/asus-ec-sensors.c
@@ -1083,8 +1083,9 @@ static const struct dmi_system_id dmi_table[] = {
 					&board_info_tuf_gaming_x670e_plus),
 	DMI_EXACT_MATCH_ASUS_BOARD_NAME("TUF GAMING X670E-PLUS WIFI",
 					&board_info_tuf_gaming_x670e_plus),
-	{},
+	{ }
 };
+MODULE_DEVICE_TABLE(dmi, dmi_table);
 
 struct ec_sensor {
 	/* this is ec_sensors enum value */
@@ -1697,8 +1698,6 @@ static int asus_ec_probe(struct platform_device *pdev)
 	return PTR_ERR_OR_ZERO(hwdev);
 }
 
-MODULE_DEVICE_TABLE(dmi, dmi_table);
-
 static struct platform_driver asus_ec_sensors_platform_driver = {
 	.driver = {
 		.name	= "asus-ec-sensors",
diff --git a/drivers/hwmon/asus_atk0110.c b/drivers/hwmon/asus_atk0110.c
index f39218140be6..13fe0767b11e 100644
--- a/drivers/hwmon/asus_atk0110.c
+++ b/drivers/hwmon/asus_atk0110.c
@@ -31,13 +31,13 @@ static const struct dmi_system_id __initconst atk_force_new_if[] = {
 		/* Old interface has broken MCH temp monitoring */
 		.ident = "Asus Sabertooth X58",
 		.matches = {
-			DMI_MATCH(DMI_BOARD_NAME, "SABERTOOTH X58")
+			DMI_MATCH(DMI_BOARD_NAME, "SABERTOOTH X58"),
 		}
 	}, {
 		/* Old interface reads the same sensor for fan0 and fan1 */
 		.ident = "Asus M5A78L",
 		.matches = {
-			DMI_MATCH(DMI_BOARD_NAME, "M5A78L")
+			DMI_MATCH(DMI_BOARD_NAME, "M5A78L"),
 		}
 	},
 	{ }
diff --git a/drivers/hwmon/asus_rog_ryujin.c b/drivers/hwmon/asus_rog_ryujin.c
index e9722c2dec63..40d39e898d50 100644
--- a/drivers/hwmon/asus_rog_ryujin.c
+++ b/drivers/hwmon/asus_rog_ryujin.c
@@ -788,19 +788,24 @@ static void rog_ryujin_remove(struct hid_device *hdev)
 }
 
 static const struct hid_device_id rog_ryujin_table[] = {
-	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUS_ROG, USB_PRODUCT_ID_RYUJIN_AIO),
-	  .driver_data = (kernel_ulong_t)&rog_ryujin_ii_360_info },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUS_ROG, USB_PRODUCT_ID_RYUJIN_III_EXTREME),
-	  .driver_data = (kernel_ulong_t)&rog_ryujin_iii_info },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUS_ROG, USB_PRODUCT_ID_RYUJIN_III_EVA),
-	  .driver_data = (kernel_ulong_t)&rog_ryujin_iii_info },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUS_ROG, USB_PRODUCT_ID_RYUJIN_III_WHITE),
-	  .driver_data = (kernel_ulong_t)&rog_ryujin_iii_info },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUS_ROG, USB_PRODUCT_ID_RYUJIN_III),
-	  .driver_data = (kernel_ulong_t)&rog_ryujin_iii_info },
+	{
+		HID_USB_DEVICE(USB_VENDOR_ID_ASUS_ROG, USB_PRODUCT_ID_RYUJIN_AIO),
+		.driver_data = (kernel_ulong_t)&rog_ryujin_ii_360_info,
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_ASUS_ROG, USB_PRODUCT_ID_RYUJIN_III_EXTREME),
+		.driver_data = (kernel_ulong_t)&rog_ryujin_iii_info,
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_ASUS_ROG, USB_PRODUCT_ID_RYUJIN_III_EVA),
+		.driver_data = (kernel_ulong_t)&rog_ryujin_iii_info,
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_ASUS_ROG, USB_PRODUCT_ID_RYUJIN_III_WHITE),
+		.driver_data = (kernel_ulong_t)&rog_ryujin_iii_info,
+	}, {
+		HID_USB_DEVICE(USB_VENDOR_ID_ASUS_ROG, USB_PRODUCT_ID_RYUJIN_III),
+		.driver_data = (kernel_ulong_t)&rog_ryujin_iii_info,
+	},
 	{ }
 };
-
 MODULE_DEVICE_TABLE(hid, rog_ryujin_table);
 
 static struct hid_driver rog_ryujin_driver = {
diff --git a/drivers/hwmon/asus_wmi_sensors.c b/drivers/hwmon/asus_wmi_sensors.c
index e58017f99aa7..9cbf21c31bd9 100644
--- a/drivers/hwmon/asus_wmi_sensors.c
+++ b/drivers/hwmon/asus_wmi_sensors.c
@@ -84,7 +84,7 @@ static const struct dmi_system_id asus_wmi_dmi_table[] = {
 	DMI_EXACT_MATCH_ASUS_BOARD_NAME("ROG STRIX X470-I GAMING"),
 	DMI_EXACT_MATCH_ASUS_BOARD_NAME("ROG ZENITH EXTREME"),
 	DMI_EXACT_MATCH_ASUS_BOARD_NAME("ROG ZENITH EXTREME ALPHA"),
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(dmi, asus_wmi_dmi_table);
 
diff --git a/drivers/hwmon/chipcap2.c b/drivers/hwmon/chipcap2.c
index 0792af932378..9408b02710ae 100644
--- a/drivers/hwmon/chipcap2.c
+++ b/drivers/hwmon/chipcap2.c
@@ -838,7 +838,7 @@ static const struct of_device_id cc2_of_match[] = {
 	{ .compatible = "amphenol,cc2d33s" },
 	{ .compatible = "amphenol,cc2d35" },
 	{ .compatible = "amphenol,cc2d35s" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, cc2_of_match);
 
diff --git a/drivers/hwmon/corsair-cpro.c b/drivers/hwmon/corsair-cpro.c
index 99fc2a124e98..4d82ba9134b2 100644
--- a/drivers/hwmon/corsair-cpro.c
+++ b/drivers/hwmon/corsair-cpro.c
@@ -676,6 +676,7 @@ static const struct hid_device_id ccp_devices[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_CORSAIR, USB_PRODUCT_ID_CORSAIR_1000D) },
 	{ }
 };
+MODULE_DEVICE_TABLE(hid, ccp_devices);
 
 static struct hid_driver ccp_driver = {
 	.name = "corsair-cpro",
@@ -685,7 +686,6 @@ static struct hid_driver ccp_driver = {
 	.raw_event = ccp_raw_event,
 };
 
-MODULE_DEVICE_TABLE(hid, ccp_devices);
 MODULE_DESCRIPTION("Corsair Commander Pro controller driver");
 MODULE_LICENSE("GPL");
 
diff --git a/drivers/hwmon/corsair-psu.c b/drivers/hwmon/corsair-psu.c
index 6eb76b018b4e..8369d88e7ee8 100644
--- a/drivers/hwmon/corsair-psu.c
+++ b/drivers/hwmon/corsair-psu.c
@@ -913,7 +913,7 @@ static const struct hid_device_id corsairpsu_idtable[] = {
 	{ HID_USB_DEVICE(0x1b1c, 0x1c1f) }, /* Corsair HX1500i Legacy, Series 2023 and 2025 */
 	{ HID_USB_DEVICE(0x1b1c, 0x1c23) }, /* Corsair HX1200i Series 2023 */
 	{ HID_USB_DEVICE(0x1b1c, 0x1c27) }, /* Corsair HX1200i Series 2025 */
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(hid, corsairpsu_idtable);
 
diff --git a/drivers/hwmon/dell-smm-hwmon.c b/drivers/hwmon/dell-smm-hwmon.c
index 51e348275d10..dd3ca3db6475 100644
--- a/drivers/hwmon/dell-smm-hwmon.c
+++ b/drivers/hwmon/dell-smm-hwmon.c
@@ -1376,7 +1376,6 @@ static const struct dmi_system_id i8k_dmi_table[] __initconst = {
 	},
 	{ }
 };
-
 MODULE_DEVICE_TABLE(dmi, i8k_dmi_table);
 
 /*
diff --git a/drivers/hwmon/dme1737.c b/drivers/hwmon/dme1737.c
index 4b928bd26972..eeb769d8a96b 100644
--- a/drivers/hwmon/dme1737.c
+++ b/drivers/hwmon/dme1737.c
@@ -2517,8 +2517,13 @@ static void dme1737_i2c_remove(struct i2c_client *client)
 }
 
 static const struct i2c_device_id dme1737_id[] = {
-	{ .name = "dme1737", .driver_data = dme1737 },
-	{ .name = "sch5027", .driver_data = sch5027 },
+	{
+		.name = "dme1737",
+		.driver_data = dme1737,
+	}, {
+		.name = "sch5027",
+		.driver_data = sch5027,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, dme1737_id);
diff --git a/drivers/hwmon/ds1621.c b/drivers/hwmon/ds1621.c
index cec08d13e04f..dd679d28d8f3 100644
--- a/drivers/hwmon/ds1621.c
+++ b/drivers/hwmon/ds1621.c
@@ -368,11 +368,22 @@ static int ds1621_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id ds1621_id[] = {
-	{ .name = "ds1621", .driver_data = ds1621 },
-	{ .name = "ds1625", .driver_data = ds1625 },
-	{ .name = "ds1631", .driver_data = ds1631 },
-	{ .name = "ds1721", .driver_data = ds1721 },
-	{ .name = "ds1731", .driver_data = ds1731 },
+	{
+		.name = "ds1621",
+		.driver_data = ds1621,
+	}, {
+		.name = "ds1625",
+		.driver_data = ds1625,
+	}, {
+		.name = "ds1631",
+		.driver_data = ds1631,
+	}, {
+		.name = "ds1721",
+		.driver_data = ds1721,
+	}, {
+		.name = "ds1731",
+		.driver_data = ds1731,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, ds1621_id);
diff --git a/drivers/hwmon/eic7700-pvt.c b/drivers/hwmon/eic7700-pvt.c
index 130cdd2683e6..fefafa54afd0 100644
--- a/drivers/hwmon/eic7700-pvt.c
+++ b/drivers/hwmon/eic7700-pvt.c
@@ -488,7 +488,7 @@ static const struct dev_pm_ops eic7700_pvt_pm_ops = {
 };
 
 static const struct of_device_id pvt_of_match[] = {
-	{ .compatible = "eswin,eic7700-pvt"},
+	{ .compatible = "eswin,eic7700-pvt" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, pvt_of_match);
diff --git a/drivers/hwmon/emc1403.c b/drivers/hwmon/emc1403.c
index 97508a2ee852..23cd5d81bb97 100644
--- a/drivers/hwmon/emc1403.c
+++ b/drivers/hwmon/emc1403.c
@@ -635,18 +635,43 @@ static const struct hwmon_chip_info emc1403_chip_info = {
 
 /* Last digit of chip name indicates number of channels */
 static const struct i2c_device_id emc1403_idtable[] = {
-	{ .name = "emc1402", .driver_data = emc1402 },
-	{ .name = "emc1403", .driver_data = emc1403 },
-	{ .name = "emc1404", .driver_data = emc1404 },
-	{ .name = "emc1412", .driver_data = emc1402 },
-	{ .name = "emc1413", .driver_data = emc1403 },
-	{ .name = "emc1414", .driver_data = emc1404 },
-	{ .name = "emc1422", .driver_data = emc1402 },
-	{ .name = "emc1423", .driver_data = emc1403 },
-	{ .name = "emc1424", .driver_data = emc1404 },
-	{ .name = "emc1428", .driver_data = emc1428 },
-	{ .name = "emc1438", .driver_data = emc1428 },
-	{ .name = "emc1442", .driver_data = emc1402 },
+	{
+		.name = "emc1402",
+		.driver_data = emc1402,
+	}, {
+		.name = "emc1403",
+		.driver_data = emc1403,
+	}, {
+		.name = "emc1404",
+		.driver_data = emc1404,
+	}, {
+		.name = "emc1412",
+		.driver_data = emc1402,
+	}, {
+		.name = "emc1413",
+		.driver_data = emc1403,
+	}, {
+		.name = "emc1414",
+		.driver_data = emc1404,
+	}, {
+		.name = "emc1422",
+		.driver_data = emc1402,
+	}, {
+		.name = "emc1423",
+		.driver_data = emc1403,
+	}, {
+		.name = "emc1424",
+		.driver_data = emc1404,
+	}, {
+		.name = "emc1428",
+		.driver_data = emc1428,
+	}, {
+		.name = "emc1438",
+		.driver_data = emc1428,
+	}, {
+		.name = "emc1442",
+		.driver_data = emc1402,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, emc1403_idtable);
@@ -684,10 +709,19 @@ static const unsigned short emc1403_address_list[] = {
 };
 
 static const struct of_device_id emc1403_of_match[] = {
-	{ .compatible = "smsc,emc1402", .data = (void *)emc1402 },
-	{ .compatible = "smsc,emc1403", .data = (void *)emc1403 },
-	{ .compatible = "smsc,emc1404", .data = (void *)emc1404 },
-	{ .compatible = "smsc,emc1428", .data = (void *)emc1428 },
+	{
+		.compatible = "smsc,emc1402",
+		.data = (void *)emc1402,
+	}, {
+		.compatible = "smsc,emc1403",
+		.data = (void *)emc1403,
+	}, {
+		.compatible = "smsc,emc1404",
+		.data = (void *)emc1404,
+	}, {
+		.compatible = "smsc,emc1428",
+		.data = (void *)emc1428,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(of, emc1403_of_match);
diff --git a/drivers/hwmon/emc1812.c b/drivers/hwmon/emc1812.c
index b031d8174c4d..eb69536cfcb4 100644
--- a/drivers/hwmon/emc1812.c
+++ b/drivers/hwmon/emc1812.c
@@ -916,11 +916,22 @@ static int emc1812_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id emc1812_id[] = {
-	{ .name = "emc1812", .driver_data = (kernel_ulong_t)&emc1812_chip_config },
-	{ .name = "emc1813", .driver_data = (kernel_ulong_t)&emc1813_chip_config },
-	{ .name = "emc1814", .driver_data = (kernel_ulong_t)&emc1814_chip_config },
-	{ .name = "emc1815", .driver_data = (kernel_ulong_t)&emc1815_chip_config },
-	{ .name = "emc1833", .driver_data = (kernel_ulong_t)&emc1833_chip_config },
+	{
+		.name = "emc1812",
+		.driver_data = (kernel_ulong_t)&emc1812_chip_config,
+	}, {
+		.name = "emc1813",
+		.driver_data = (kernel_ulong_t)&emc1813_chip_config,
+	}, {
+		.name = "emc1814",
+		.driver_data = (kernel_ulong_t)&emc1814_chip_config,
+	}, {
+		.name = "emc1815",
+		.driver_data = (kernel_ulong_t)&emc1815_chip_config,
+	}, {
+		.name = "emc1833",
+		.driver_data = (kernel_ulong_t)&emc1833_chip_config,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, emc1812_id);
@@ -928,23 +939,23 @@ MODULE_DEVICE_TABLE(i2c, emc1812_id);
 static const struct of_device_id emc1812_of_match[] = {
 	{
 		.compatible = "microchip,emc1812",
-		.data = &emc1812_chip_config
+		.data = &emc1812_chip_config,
 	},
 	{
 		.compatible = "microchip,emc1813",
-		.data = &emc1813_chip_config
+		.data = &emc1813_chip_config,
 	},
 	{
 		.compatible = "microchip,emc1814",
-		.data = &emc1814_chip_config
+		.data = &emc1814_chip_config,
 	},
 	{
 		.compatible = "microchip,emc1815",
-		.data = &emc1815_chip_config
+		.data = &emc1815_chip_config,
 	},
 	{
 		.compatible = "microchip,emc1833",
-		.data = &emc1833_chip_config
+		.data = &emc1833_chip_config,
 	},
 	{ }
 };
diff --git a/drivers/hwmon/emc2305.c b/drivers/hwmon/emc2305.c
index 9ed8484fb6ed..a6483e2d4a3a 100644
--- a/drivers/hwmon/emc2305.c
+++ b/drivers/hwmon/emc2305.c
@@ -736,8 +736,8 @@ static void emc2305_shutdown(struct i2c_client *client)
 }
 
 static const struct of_device_id of_emc2305_match_table[] = {
-	{ .compatible = "microchip,emc2305", },
-	{},
+	{ .compatible = "microchip,emc2305" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, of_emc2305_match_table);
 
diff --git a/drivers/hwmon/fs1603.c b/drivers/hwmon/fs1603.c
index 21e545a61bb3..c196f5a58cb3 100644
--- a/drivers/hwmon/fs1603.c
+++ b/drivers/hwmon/fs1603.c
@@ -456,30 +456,44 @@ static int fs1603_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id fs1603_id[] = {
-	{ .name = "fs1603",
-	  .driver_data = (kernel_ulong_t)&fs1603_models[fs1603] },
-	{ .name = "fs1604",
-	  .driver_data = (kernel_ulong_t)&fs1603_models[fs1603] },
-	{ .name = "fs1606",
-	  .driver_data = (kernel_ulong_t)&fs1603_models[fs1606] },
-	{ .name = "fs1606_0600",
-	  .driver_data = (kernel_ulong_t)&fs1603_models[fs1606_0600] },
-	{ .name = "fs1606_2500",
-	  .driver_data = (kernel_ulong_t)&fs1603_models[fs1603] },
-	{ .name = "fs1006_5000",
-	  .driver_data = (kernel_ulong_t)&fs1603_models[fs1603] },
-	{ .name = "fs1006_3300",
-	  .driver_data = (kernel_ulong_t)&fs1603_models[fs1603] },
-	{}
+	{
+		.name = "fs1603",
+		.driver_data = (kernel_ulong_t)&fs1603_models[fs1603],
+	}, {
+		.name = "fs1604",
+		.driver_data = (kernel_ulong_t)&fs1603_models[fs1603],
+	}, {
+		.name = "fs1606",
+		.driver_data = (kernel_ulong_t)&fs1603_models[fs1606],
+	}, {
+		.name = "fs1606_0600",
+		.driver_data = (kernel_ulong_t)&fs1603_models[fs1606_0600],
+	}, {
+		.name = "fs1606_2500",
+		.driver_data = (kernel_ulong_t)&fs1603_models[fs1603],
+	}, {
+		.name = "fs1006_5000",
+		.driver_data = (kernel_ulong_t)&fs1603_models[fs1603],
+	}, {
+		.name = "fs1006_3300",
+		.driver_data = (kernel_ulong_t)&fs1603_models[fs1603],
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(i2c, fs1603_id);
 
 static const struct of_device_id fs1603_of_match[] = {
-	{ .compatible = "tdk,fs1603", .data = &fs1603_models[fs1603] },
-	{ .compatible = "tdk,fs1606", .data = &fs1603_models[fs1606] },
-	{ .compatible = "tdk,fs1606-0600",
-	  .data = &fs1603_models[fs1606_0600] },
-	{}
+	{
+		.compatible = "tdk,fs1603",
+		.data = &fs1603_models[fs1603],
+	}, {
+		.compatible = "tdk,fs1606",
+		.data = &fs1603_models[fs1606],
+	}, {
+		.compatible = "tdk,fs1606-0600",
+		.data = &fs1603_models[fs1606_0600],
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, fs1603_of_match);
 
diff --git a/drivers/hwmon/fschmd.c b/drivers/hwmon/fschmd.c
index 2f5c3e3b644d..cad8e40b527f 100644
--- a/drivers/hwmon/fschmd.c
+++ b/drivers/hwmon/fschmd.c
@@ -226,13 +226,28 @@ static struct fschmd_data *fschmd_update_device(struct device *dev);
  */
 
 static const struct i2c_device_id fschmd_id[] = {
-	{ .name = "fscpos", .driver_data = fscpos },
-	{ .name = "fscher", .driver_data = fscher },
-	{ .name = "fscscy", .driver_data = fscscy },
-	{ .name = "fschrc", .driver_data = fschrc },
-	{ .name = "fschmd", .driver_data = fschmd },
-	{ .name = "fschds", .driver_data = fschds },
-	{ .name = "fscsyl", .driver_data = fscsyl },
+	{
+		.name = "fscpos",
+		.driver_data = fscpos,
+	}, {
+		.name = "fscher",
+		.driver_data = fscher,
+	}, {
+		.name = "fscscy",
+		.driver_data = fscscy,
+	}, {
+		.name = "fschrc",
+		.driver_data = fschrc,
+	}, {
+		.name = "fschmd",
+		.driver_data = fschmd,
+	}, {
+		.name = "fschds",
+		.driver_data = fschds,
+	}, {
+		.name = "fscsyl",
+		.driver_data = fscsyl,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, fschmd_id);
diff --git a/drivers/hwmon/g762.c b/drivers/hwmon/g762.c
index 26ab00f4d130..d765bba167ba 100644
--- a/drivers/hwmon/g762.c
+++ b/drivers/hwmon/g762.c
@@ -571,7 +571,7 @@ static const struct of_device_id g762_dt_match[] = {
 	{ .compatible = "gmt,g761" },
 	{ .compatible = "gmt,g762" },
 	{ .compatible = "gmt,g763" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, g762_dt_match);
 
diff --git a/drivers/hwmon/gigabyte_waterforce.c b/drivers/hwmon/gigabyte_waterforce.c
index cb45f6cdaf08..2cd7aef812b2 100644
--- a/drivers/hwmon/gigabyte_waterforce.c
+++ b/drivers/hwmon/gigabyte_waterforce.c
@@ -413,7 +413,6 @@ static const struct hid_device_id waterforce_table[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_GIGABYTE, USB_PRODUCT_ID_WATERFORCE) },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(hid, waterforce_table);
 
 static struct hid_driver waterforce_driver = {
diff --git a/drivers/hwmon/gpd-fan.c b/drivers/hwmon/gpd-fan.c
index ea9b51a053b6..4326d32d5053 100644
--- a/drivers/hwmon/gpd-fan.c
+++ b/drivers/hwmon/gpd-fan.c
@@ -124,7 +124,7 @@ static const struct dmi_system_id dmi_table[] = {
 		// GPD Win Mini with AMD Ryzen 8840U
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "GPD"),
-			DMI_MATCH(DMI_PRODUCT_NAME, "G1617-01")
+			DMI_MATCH(DMI_PRODUCT_NAME, "G1617-01"),
 		},
 		.driver_data = &gpd_win_mini_drvdata,
 	},
@@ -133,7 +133,7 @@ static const struct dmi_system_id dmi_table[] = {
 		// GPD Win Mini with AMD Ryzen HX370
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "GPD"),
-			DMI_MATCH(DMI_PRODUCT_NAME, "G1617-02")
+			DMI_MATCH(DMI_PRODUCT_NAME, "G1617-02"),
 		},
 		.driver_data = &gpd_win_mini_drvdata,
 	},
@@ -142,7 +142,7 @@ static const struct dmi_system_id dmi_table[] = {
 		// GPD Win Mini with AMD Ryzen HX370
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "GPD"),
-			DMI_MATCH(DMI_PRODUCT_NAME, "G1617-02-L")
+			DMI_MATCH(DMI_PRODUCT_NAME, "G1617-02-L"),
 		},
 		.driver_data = &gpd_win_mini_drvdata,
 	},
@@ -240,8 +240,9 @@ static const struct dmi_system_id dmi_table[] = {
 		},
 		.driver_data = &gpd_mpc2_drvdata,
 	},
-	{}
+	{ }
 };
+MODULE_DEVICE_TABLE(dmi, dmi_table);
 
 static const struct gpd_fan_drvdata *gpd_module_drvdata[] = {
 	&gpd_win_mini_drvdata, &gpd_win4_drvdata, &gpd_wm2_drvdata,
@@ -736,8 +737,6 @@ static void __exit gpd_fan_exit(void)
 	platform_driver_unregister(&gpd_fan_driver);
 }
 
-MODULE_DEVICE_TABLE(dmi, dmi_table);
-
 module_init(gpd_fan_init);
 module_exit(gpd_fan_exit);
 
diff --git a/drivers/hwmon/gpio-fan.c b/drivers/hwmon/gpio-fan.c
index 55c812442b4f..77bf0a9ee0b4 100644
--- a/drivers/hwmon/gpio-fan.c
+++ b/drivers/hwmon/gpio-fan.c
@@ -516,8 +516,8 @@ static int gpio_fan_get_of_data(struct gpio_fan_data *fan_data)
 }
 
 static const struct of_device_id of_gpio_fan_match[] = {
-	{ .compatible = "gpio-fan", },
-	{},
+	{ .compatible = "gpio-fan" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, of_gpio_fan_match);
 
diff --git a/drivers/hwmon/gsc-hwmon.c b/drivers/hwmon/gsc-hwmon.c
index 9424deb98590..3226f4c525f4 100644
--- a/drivers/hwmon/gsc-hwmon.c
+++ b/drivers/hwmon/gsc-hwmon.c
@@ -406,8 +406,8 @@ static int gsc_hwmon_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id gsc_hwmon_of_match[] = {
-	{ .compatible = "gw,gsc-adc", },
-	{}
+	{ .compatible = "gw,gsc-adc" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, gsc_hwmon_of_match);
 
diff --git a/drivers/hwmon/gxp-fan-ctrl.c b/drivers/hwmon/gxp-fan-ctrl.c
index c96210a30852..0a2b4f9434c7 100644
--- a/drivers/hwmon/gxp-fan-ctrl.c
+++ b/drivers/hwmon/gxp-fan-ctrl.c
@@ -130,8 +130,8 @@ static int gxp_fan_ctrl_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id gxp_fan_ctrl_of_match[] = {
-	{ .compatible = "hpe,gxp-fan-ctrl", },
-	{},
+	{ .compatible = "hpe,gxp-fan-ctrl" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, gxp_fan_ctrl_of_match);
 
diff --git a/drivers/hwmon/hih6130.c b/drivers/hwmon/hih6130.c
index c8de12f88f1e..2ec3f97a937c 100644
--- a/drivers/hwmon/hih6130.c
+++ b/drivers/hwmon/hih6130.c
@@ -240,7 +240,7 @@ static const struct i2c_device_id hih6130_id[] = {
 MODULE_DEVICE_TABLE(i2c, hih6130_id);
 
 static const struct of_device_id hih6130_of_match[] = {
-	{ .compatible = "honeywell,hih6130", },
+	{ .compatible = "honeywell,hih6130" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, hih6130_of_match);
diff --git a/drivers/hwmon/honor-fmi.c b/drivers/hwmon/honor-fmi.c
index c43a736b99ed..7fa4c4a4a655 100644
--- a/drivers/hwmon/honor-fmi.c
+++ b/drivers/hwmon/honor-fmi.c
@@ -29,7 +29,7 @@ static const struct dmi_system_id honor_fmi_dmi_table[] = {
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "FMI-XX"),
 		},
 	},
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(dmi, honor_fmi_dmi_table);
 
diff --git a/drivers/hwmon/hp-wmi-sensors.c b/drivers/hwmon/hp-wmi-sensors.c
index f6c0613adc4c..b77e1663bdba 100644
--- a/drivers/hwmon/hp-wmi-sensors.c
+++ b/drivers/hwmon/hp-wmi-sensors.c
@@ -2079,7 +2079,7 @@ static int hp_wmi_sensors_probe(struct wmi_device *wdev, const void *context)
 
 static const struct wmi_device_id hp_wmi_sensors_id_table[] = {
 	{ .guid_string = HP_WMI_NUMERIC_SENSOR_GUID },
-	{},
+	{ }
 };
 
 static struct wmi_driver hp_wmi_sensors_driver = {
diff --git a/drivers/hwmon/hs3001.c b/drivers/hwmon/hs3001.c
index fde3f5683f74..b1e4a4e301b4 100644
--- a/drivers/hwmon/hs3001.c
+++ b/drivers/hwmon/hs3001.c
@@ -172,12 +172,11 @@ static const struct i2c_device_id hs3001_ids[] = {
 	{ .name = "hs3001" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, hs3001_ids);
 
 static const struct of_device_id hs3001_of_match[] = {
-	{.compatible = "renesas,hs3001"},
-	{ },
+	{ .compatible = "renesas,hs3001" },
+	{ }
 };
 
 MODULE_DEVICE_TABLE(of, hs3001_of_match);
diff --git a/drivers/hwmon/i5500_temp.c b/drivers/hwmon/i5500_temp.c
index bf006cb272b1..fa1bd8fc3d94 100644
--- a/drivers/hwmon/i5500_temp.c
+++ b/drivers/hwmon/i5500_temp.c
@@ -97,7 +97,6 @@ static const struct pci_device_id i5500_temp_ids[] = {
 	{ PCI_DEVICE(PCI_VENDOR_ID_INTEL, 0x3438) },
 	{ 0 },
 };
-
 MODULE_DEVICE_TABLE(pci, i5500_temp_ids);
 
 static int i5500_temp_probe(struct pci_dev *pdev,
diff --git a/drivers/hwmon/ibmpowernv.c b/drivers/hwmon/ibmpowernv.c
index 75ba50215bc6..074fc90b2cde 100644
--- a/drivers/hwmon/ibmpowernv.c
+++ b/drivers/hwmon/ibmpowernv.c
@@ -695,8 +695,8 @@ static const struct platform_device_id opal_sensor_driver_ids[] = {
 MODULE_DEVICE_TABLE(platform, opal_sensor_driver_ids);
 
 static const struct of_device_id opal_sensor_match[] = {
-	{ .compatible	= "ibm,opal-sensor" },
-	{ },
+	{ .compatible = "ibm,opal-sensor" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, opal_sensor_match);
 
diff --git a/drivers/hwmon/iio_hwmon.c b/drivers/hwmon/iio_hwmon.c
index 84140068c5f6..65eb0b94b803 100644
--- a/drivers/hwmon/iio_hwmon.c
+++ b/drivers/hwmon/iio_hwmon.c
@@ -201,7 +201,7 @@ static int iio_hwmon_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id iio_hwmon_of_match[] = {
-	{ .compatible = "iio-hwmon", },
+	{ .compatible = "iio-hwmon" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, iio_hwmon_of_match);
diff --git a/drivers/hwmon/ina209.c b/drivers/hwmon/ina209.c
index 897748236ccb..62c7174efb12 100644
--- a/drivers/hwmon/ina209.c
+++ b/drivers/hwmon/ina209.c
@@ -584,7 +584,7 @@ MODULE_DEVICE_TABLE(i2c, ina209_id);
 
 static const struct of_device_id ina209_of_match[] = {
 	{ .compatible = "ti,ina209" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ina209_of_match);
 
diff --git a/drivers/hwmon/ina238.c b/drivers/hwmon/ina238.c
index df56fc86ea99..a969d58d712d 100644
--- a/drivers/hwmon/ina238.c
+++ b/drivers/hwmon/ina238.c
@@ -993,12 +993,25 @@ static int ina238_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id ina238_id[] = {
-	{ .name = "ina228", .driver_data = ina228 },
-	{ .name = "ina237", .driver_data = ina237 },
-	{ .name = "ina238", .driver_data = ina238 },
-	{ .name = "ina700", .driver_data = ina700 },
-	{ .name = "ina780", .driver_data = ina780 },
-	{ .name = "sq52206", .driver_data = sq52206 },
+	{
+		.name = "ina228",
+		.driver_data = ina228,
+	}, {
+		.name = "ina237",
+		.driver_data = ina237,
+	}, {
+		.name = "ina238",
+		.driver_data = ina238,
+	}, {
+		.name = "ina700",
+		.driver_data = ina700,
+	}, {
+		.name = "ina780",
+		.driver_data = ina780,
+	}, {
+		.name = "sq52206",
+		.driver_data = sq52206,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, ina238_id);
@@ -1006,27 +1019,27 @@ MODULE_DEVICE_TABLE(i2c, ina238_id);
 static const struct of_device_id ina238_of_match[] = {
 	{
 		.compatible = "ti,ina228",
-		.data = (void *)ina228
+		.data = (void *)ina228,
 	},
 	{
 		.compatible = "ti,ina237",
-		.data = (void *)ina237
+		.data = (void *)ina237,
 	},
 	{
 		.compatible = "ti,ina238",
-		.data = (void *)ina238
+		.data = (void *)ina238,
 	},
 	{
 		.compatible = "ti,ina700",
-		.data = (void *)ina700
+		.data = (void *)ina700,
 	},
 	{
 		.compatible = "ti,ina780",
-		.data = (void *)ina780
+		.data = (void *)ina780,
 	},
 	{
 		.compatible = "silergy,sq52206",
-		.data = (void *)sq52206
+		.data = (void *)sq52206,
 	},
 	{ }
 };
diff --git a/drivers/hwmon/ina2xx.c b/drivers/hwmon/ina2xx.c
index 1d3a2f40905d..342ad3228e0d 100644
--- a/drivers/hwmon/ina2xx.c
+++ b/drivers/hwmon/ina2xx.c
@@ -1133,16 +1133,37 @@ static int ina2xx_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id ina2xx_id[] = {
-	{ .name = "ina219", .driver_data = ina219 },
-	{ .name = "ina220", .driver_data = ina219 },
-	{ .name = "ina226", .driver_data = ina226 },
-	{ .name = "ina230", .driver_data = ina226 },
-	{ .name = "ina231", .driver_data = ina226 },
-	{ .name = "ina232", .driver_data = ina232 },
-	{ .name = "ina234", .driver_data = ina234 },
-	{ .name = "ina236", .driver_data = ina232 },
-	{ .name = "ina260", .driver_data = ina260 },
-	{ .name = "sy24655", .driver_data = sy24655 },
+	{
+		.name = "ina219",
+		.driver_data = ina219,
+	}, {
+		.name = "ina220",
+		.driver_data = ina219,
+	}, {
+		.name = "ina226",
+		.driver_data = ina226,
+	}, {
+		.name = "ina230",
+		.driver_data = ina226,
+	}, {
+		.name = "ina231",
+		.driver_data = ina226,
+	}, {
+		.name = "ina232",
+		.driver_data = ina232,
+	}, {
+		.name = "ina234",
+		.driver_data = ina234,
+	}, {
+		.name = "ina236",
+		.driver_data = ina232,
+	}, {
+		.name = "ina260",
+		.driver_data = ina260,
+	}, {
+		.name = "sy24655",
+		.driver_data = sy24655,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, ina2xx_id);
@@ -1150,43 +1171,43 @@ MODULE_DEVICE_TABLE(i2c, ina2xx_id);
 static const struct of_device_id ina2xx_of_match[] = {
 	{
 		.compatible = "silergy,sy24655",
-		.data = (void *)sy24655
+		.data = (void *)sy24655,
 	},
 	{
 		.compatible = "ti,ina219",
-		.data = (void *)ina219
+		.data = (void *)ina219,
 	},
 	{
 		.compatible = "ti,ina220",
-		.data = (void *)ina219
+		.data = (void *)ina219,
 	},
 	{
 		.compatible = "ti,ina226",
-		.data = (void *)ina226
+		.data = (void *)ina226,
 	},
 	{
 		.compatible = "ti,ina230",
-		.data = (void *)ina226
+		.data = (void *)ina226,
 	},
 	{
 		.compatible = "ti,ina231",
-		.data = (void *)ina226
+		.data = (void *)ina226,
 	},
 	{
 		.compatible = "ti,ina232",
-		.data = (void *)ina232
+		.data = (void *)ina232,
 	},
 	{
 		.compatible = "ti,ina234",
-		.data = (void *)ina234
+		.data = (void *)ina234,
 	},
 	{
 		.compatible = "ti,ina236",
-		.data = (void *)ina232
+		.data = (void *)ina232,
 	},
 	{
 		.compatible = "ti,ina260",
-		.data = (void *)ina260
+		.data = (void *)ina260,
 	},
 	{ }
 };
diff --git a/drivers/hwmon/ina3221.c b/drivers/hwmon/ina3221.c
index 35aa255b8c62..4917e190f2ac 100644
--- a/drivers/hwmon/ina3221.c
+++ b/drivers/hwmon/ina3221.c
@@ -996,7 +996,7 @@ static DEFINE_RUNTIME_DEV_PM_OPS(ina3221_pm, ina3221_suspend, ina3221_resume,
 				 NULL);
 
 static const struct of_device_id ina3221_of_match_table[] = {
-	{ .compatible = "ti,ina3221", },
+	{ .compatible = "ti,ina3221" },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, ina3221_of_match_table);
diff --git a/drivers/hwmon/ionic-hwmon.c b/drivers/hwmon/ionic-hwmon.c
index 78143df75a8f..81bb2dac2563 100644
--- a/drivers/hwmon/ionic-hwmon.c
+++ b/drivers/hwmon/ionic-hwmon.c
@@ -473,8 +473,8 @@ static void ionic_hwmon_remove(struct auxiliary_device *adev)
 }
 
 static const struct auxiliary_device_id ionic_hwmon_id_table[] = {
-	{ .name = "ionic.hwmon", },
-	{}
+	{ .name = "ionic.hwmon" },
+	{ }
 };
 MODULE_DEVICE_TABLE(auxiliary, ionic_hwmon_id_table);
 
diff --git a/drivers/hwmon/isl28022.c b/drivers/hwmon/isl28022.c
index d91fc57002b6..fb4fa6261e61 100644
--- a/drivers/hwmon/isl28022.c
+++ b/drivers/hwmon/isl28022.c
@@ -481,7 +481,7 @@ static const struct i2c_device_id isl28022_ids[] = {
 MODULE_DEVICE_TABLE(i2c, isl28022_ids);
 
 static const struct of_device_id isl28022_of_match[] = {
-	{ .compatible = "renesas,isl28022"},
+	{ .compatible = "renesas,isl28022" },
 	{ /* LIST END */ }
 };
 MODULE_DEVICE_TABLE(of, isl28022_of_match);
diff --git a/drivers/hwmon/jc42.c b/drivers/hwmon/jc42.c
index f57e42386d50..fc941c964a66 100644
--- a/drivers/hwmon/jc42.c
+++ b/drivers/hwmon/jc42.c
@@ -574,7 +574,7 @@ static const struct i2c_device_id jc42_id[] = {
 MODULE_DEVICE_TABLE(i2c, jc42_id);
 
 static const struct of_device_id jc42_of_ids[] = {
-	{ .compatible = "jedec,jc-42.4-temp", },
+	{ .compatible = "jedec,jc-42.4-temp" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, jc42_of_ids);
diff --git a/drivers/hwmon/kbatt.c b/drivers/hwmon/kbatt.c
index 30dfcee485da..712a28339521 100644
--- a/drivers/hwmon/kbatt.c
+++ b/drivers/hwmon/kbatt.c
@@ -132,7 +132,7 @@ static int kbatt_probe(struct auxiliary_device *auxdev,
 
 static const struct auxiliary_device_id kbatt_devtype_aux[] = {
 	{ .name = "keba.batt" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(auxiliary, kbatt_devtype_aux);
 
diff --git a/drivers/hwmon/kfan.c b/drivers/hwmon/kfan.c
index e093a6a09267..9b684e4567a0 100644
--- a/drivers/hwmon/kfan.c
+++ b/drivers/hwmon/kfan.c
@@ -229,7 +229,7 @@ static int kfan_probe(struct auxiliary_device *auxdev,
 
 static const struct auxiliary_device_id kfan_devtype_aux[] = {
 	{ .name = "keba.fan" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(auxiliary, kfan_devtype_aux);
 
diff --git a/drivers/hwmon/lan966x-hwmon.c b/drivers/hwmon/lan966x-hwmon.c
index 015ea55120e9..2d198ee1d880 100644
--- a/drivers/hwmon/lan966x-hwmon.c
+++ b/drivers/hwmon/lan966x-hwmon.c
@@ -377,7 +377,7 @@ static int lan966x_hwmon_probe(struct platform_device *pdev)
 
 static const struct of_device_id lan966x_hwmon_of_match[] = {
 	{ .compatible = "microchip,lan9668-hwmon" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, lan966x_hwmon_of_match);
 
diff --git a/drivers/hwmon/lan969x-fan.c b/drivers/hwmon/lan969x-fan.c
index c3a3850b8cf3..5264947f9ffc 100644
--- a/drivers/hwmon/lan969x-fan.c
+++ b/drivers/hwmon/lan969x-fan.c
@@ -422,7 +422,7 @@ static int lan969x_fan_probe(struct platform_device *pdev)
 
 static const struct of_device_id lan969x_fan_match[] = {
 	{ .compatible = "microchip,lan9691-fan" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, lan969x_fan_match);
 
diff --git a/drivers/hwmon/lenovo-ec-sensors.c b/drivers/hwmon/lenovo-ec-sensors.c
index 46b6e2447b14..748dd0f534bc 100644
--- a/drivers/hwmon/lenovo-ec-sensors.c
+++ b/drivers/hwmon/lenovo-ec-sensors.c
@@ -502,7 +502,7 @@ static const struct dmi_system_id thinkstation_dmi_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "30HJ"),
 		},
 	},
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(dmi, thinkstation_dmi_table);
 
diff --git a/drivers/hwmon/lm63.c b/drivers/hwmon/lm63.c
index 384b7835a8ee..629c4fd8a6ef 100644
--- a/drivers/hwmon/lm63.c
+++ b/drivers/hwmon/lm63.c
@@ -1555,10 +1555,19 @@ static int lm63_probe(struct i2c_client *client)
  */
 
 static const struct i2c_device_id lm63_id[] = {
-	{ .name = "lm63", .driver_data = lm63 },
-	{ .name = "lm64", .driver_data = lm64 },
-	{ .name = "lm96163", .driver_data = lm96163 },
-	{ .name = "ctf2301", .driver_data = ctf2301 },
+	{
+		.name = "lm63",
+		.driver_data = lm63,
+	}, {
+		.name = "lm64",
+		.driver_data = lm64,
+	}, {
+		.name = "lm96163",
+		.driver_data = lm96163,
+	}, {
+		.name = "ctf2301",
+		.driver_data = ctf2301,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, lm63_id);
@@ -1566,21 +1575,21 @@ MODULE_DEVICE_TABLE(i2c, lm63_id);
 static const struct of_device_id lm63_of_match[] = {
 	{
 		.compatible = "national,lm63",
-		.data = (void *)lm63
+		.data = (void *)lm63,
 	},
 	{
 		.compatible = "national,lm64",
-		.data = (void *)lm64
+		.data = (void *)lm64,
 	},
 	{
 		.compatible = "national,lm96163",
-		.data = (void *)lm96163
+		.data = (void *)lm96163,
 	},
 	{
 		.compatible = "sensylink,ctf2301",
-		.data = (void *)ctf2301
+		.data = (void *)ctf2301,
 	},
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, lm63_of_match);
 
diff --git a/drivers/hwmon/lm70.c b/drivers/hwmon/lm70.c
index c3eb415ce464..68421037d61a 100644
--- a/drivers/hwmon/lm70.c
+++ b/drivers/hwmon/lm70.c
@@ -157,7 +157,7 @@ static const struct of_device_id lm70_of_ids[] = {
 		.compatible = "ti,lm74",
 		.data = (void *) LM70_CHIP_LM74,
 	},
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, lm70_of_ids);
 #endif
@@ -191,13 +191,26 @@ static int lm70_probe(struct spi_device *spi)
 }
 
 static const struct spi_device_id lm70_ids[] = {
-	{ .name = "lm70",   .driver_data = LM70_CHIP_LM70 },
-	{ .name = "tmp121", .driver_data = LM70_CHIP_TMP121 },
-	{ .name = "tmp122", .driver_data = LM70_CHIP_TMP122 },
-	{ .name = "tmp125", .driver_data = LM70_CHIP_TMP125 },
-	{ .name = "lm71",   .driver_data = LM70_CHIP_LM71 },
-	{ .name = "lm74",   .driver_data = LM70_CHIP_LM74 },
-	{ },
+	{
+		.name = "lm70",
+		.driver_data = LM70_CHIP_LM70,
+	}, {
+		.name = "tmp121",
+		.driver_data = LM70_CHIP_TMP121,
+	}, {
+		.name = "tmp122",
+		.driver_data = LM70_CHIP_TMP122,
+	}, {
+		.name = "tmp125",
+		.driver_data = LM70_CHIP_TMP125,
+	}, {
+		.name = "lm71",
+		.driver_data = LM70_CHIP_LM71,
+	}, {
+		.name = "lm74",
+		.driver_data = LM70_CHIP_LM74,
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(spi, lm70_ids);
 
diff --git a/drivers/hwmon/lm73.c b/drivers/hwmon/lm73.c
index 86090d17fd8b..ed5f93cd8a60 100644
--- a/drivers/hwmon/lm73.c
+++ b/drivers/hwmon/lm73.c
@@ -266,9 +266,8 @@ static const struct of_device_id lm73_of_match[] = {
 	{
 		.compatible = "ti,lm73",
 	},
-	{ },
+	{ }
 };
-
 MODULE_DEVICE_TABLE(of, lm73_of_match);
 
 static struct i2c_driver lm73_driver = {
diff --git a/drivers/hwmon/lm75.c b/drivers/hwmon/lm75.c
index 2fa8c85f0326..a06bc39b1ce6 100644
--- a/drivers/hwmon/lm75.c
+++ b/drivers/hwmon/lm75.c
@@ -866,39 +866,106 @@ static int lm75_i2c_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id lm75_i2c_ids[] = {
-	{ .name = "adt75", .driver_data = adt75 },
-	{ .name = "as6200", .driver_data = as6200 },
-	{ .name = "at30ts74", .driver_data = at30ts74 },
-	{ .name = "ds1775", .driver_data = ds1775 },
-	{ .name = "ds75", .driver_data = ds75 },
-	{ .name = "ds7505", .driver_data = ds7505 },
-	{ .name = "g751", .driver_data = g751 },
-	{ .name = "lm75", .driver_data = lm75 },
-	{ .name = "lm75a", .driver_data = lm75a },
-	{ .name = "lm75b", .driver_data = lm75b },
-	{ .name = "max6625", .driver_data = max6625 },
-	{ .name = "max6626", .driver_data = max6626 },
-	{ .name = "max31725", .driver_data = max31725 },
-	{ .name = "max31726", .driver_data = max31725 },
-	{ .name = "max31875", .driver_data = max31875 },
-	{ .name = "mcp980x", .driver_data = mcp980x },
-	{ .name = "nct7715", .driver_data = nct7715 },
-	{ .name = "p3t1750", .driver_data = p3t1750 },
-	{ .name = "p3t1755", .driver_data = p3t1755 },
-	{ .name = "pct2075", .driver_data = pct2075 },
-	{ .name = "stds75", .driver_data = stds75 },
-	{ .name = "stlm75", .driver_data = stlm75 },
-	{ .name = "tcn75", .driver_data = tcn75 },
-	{ .name = "tmp100", .driver_data = tmp100 },
-	{ .name = "tmp101", .driver_data = tmp101 },
-	{ .name = "tmp105", .driver_data = tmp105 },
-	{ .name = "tmp112", .driver_data = tmp112 },
-	{ .name = "tmp175", .driver_data = tmp175 },
-	{ .name = "tmp275", .driver_data = tmp275 },
-	{ .name = "tmp75", .driver_data = tmp75 },
-	{ .name = "tmp75b", .driver_data = tmp75b },
-	{ .name = "tmp75c", .driver_data = tmp75c },
-	{ .name = "tmp1075", .driver_data = tmp1075 },
+	{
+		.name = "adt75",
+		.driver_data = adt75,
+	}, {
+		.name = "as6200",
+		.driver_data = as6200,
+	}, {
+		.name = "at30ts74",
+		.driver_data = at30ts74,
+	}, {
+		.name = "ds1775",
+		.driver_data = ds1775,
+	}, {
+		.name = "ds75",
+		.driver_data = ds75,
+	}, {
+		.name = "ds7505",
+		.driver_data = ds7505,
+	}, {
+		.name = "g751",
+		.driver_data = g751,
+	}, {
+		.name = "lm75",
+		.driver_data = lm75,
+	}, {
+		.name = "lm75a",
+		.driver_data = lm75a,
+	}, {
+		.name = "lm75b",
+		.driver_data = lm75b,
+	}, {
+		.name = "max6625",
+		.driver_data = max6625,
+	}, {
+		.name = "max6626",
+		.driver_data = max6626,
+	}, {
+		.name = "max31725",
+		.driver_data = max31725,
+	}, {
+		.name = "max31726",
+		.driver_data = max31725,
+	}, {
+		.name = "max31875",
+		.driver_data = max31875,
+	}, {
+		.name = "mcp980x",
+		.driver_data = mcp980x,
+	}, {
+		.name = "nct7715",
+		.driver_data = nct7715,
+	}, {
+		.name = "p3t1750",
+		.driver_data = p3t1750,
+	}, {
+		.name = "p3t1755",
+		.driver_data = p3t1755,
+	}, {
+		.name = "pct2075",
+		.driver_data = pct2075,
+	}, {
+		.name = "stds75",
+		.driver_data = stds75,
+	}, {
+		.name = "stlm75",
+		.driver_data = stlm75,
+	}, {
+		.name = "tcn75",
+		.driver_data = tcn75,
+	}, {
+		.name = "tmp100",
+		.driver_data = tmp100,
+	}, {
+		.name = "tmp101",
+		.driver_data = tmp101,
+	}, {
+		.name = "tmp105",
+		.driver_data = tmp105,
+	}, {
+		.name = "tmp112",
+		.driver_data = tmp112,
+	}, {
+		.name = "tmp175",
+		.driver_data = tmp175,
+	}, {
+		.name = "tmp275",
+		.driver_data = tmp275,
+	}, {
+		.name = "tmp75",
+		.driver_data = tmp75,
+	}, {
+		.name = "tmp75b",
+		.driver_data = tmp75b,
+	}, {
+		.name = "tmp75c",
+		.driver_data = tmp75c,
+	}, {
+		.name = "tmp1075",
+		.driver_data = tmp1075,
+	},
 	{ /* LIST END */ }
 };
 MODULE_DEVICE_TABLE(i2c, lm75_i2c_ids);
@@ -937,137 +1004,137 @@ static int lm75_i3c_probe(struct i3c_device *i3cdev)
 static const struct of_device_id lm75_of_match[] = {
 	{
 		.compatible = "adi,adt75",
-		.data = (void *)adt75
+		.data = (void *)adt75,
 	},
 	{
 		.compatible = "adi,max31875",
-		.data = (void *)max31875
+		.data = (void *)max31875,
 	},
 	{
 		.compatible = "ams,as6200",
-		.data = (void *)as6200
+		.data = (void *)as6200,
 	},
 	{
 		.compatible = "atmel,at30ts74",
-		.data = (void *)at30ts74
+		.data = (void *)at30ts74,
 	},
 	{
 		.compatible = "dallas,ds1775",
-		.data = (void *)ds1775
+		.data = (void *)ds1775,
 	},
 	{
 		.compatible = "dallas,ds75",
-		.data = (void *)ds75
+		.data = (void *)ds75,
 	},
 	{
 		.compatible = "dallas,ds7505",
-		.data = (void *)ds7505
+		.data = (void *)ds7505,
 	},
 	{
 		.compatible = "gmt,g751",
-		.data = (void *)g751
+		.data = (void *)g751,
 	},
 	{
 		.compatible = "national,lm75",
-		.data = (void *)lm75
+		.data = (void *)lm75,
 	},
 	{
 		.compatible = "national,lm75a",
-		.data = (void *)lm75a
+		.data = (void *)lm75a,
 	},
 	{
 		.compatible = "national,lm75b",
-		.data = (void *)lm75b
+		.data = (void *)lm75b,
 	},
 	{
 		.compatible = "maxim,max6625",
-		.data = (void *)max6625
+		.data = (void *)max6625,
 	},
 	{
 		.compatible = "maxim,max6626",
-		.data = (void *)max6626
+		.data = (void *)max6626,
 	},
 	{
 		.compatible = "maxim,max31725",
-		.data = (void *)max31725
+		.data = (void *)max31725,
 	},
 	{
 		.compatible = "maxim,max31726",
-		.data = (void *)max31725
+		.data = (void *)max31725,
 	},
 	{
 		.compatible = "maxim,mcp980x",
-		.data = (void *)mcp980x
+		.data = (void *)mcp980x,
 	},
 	{
 		.compatible = "nxp,p3t1750",
-		.data = (void *)p3t1750
+		.data = (void *)p3t1750,
 	},
 	{
 		.compatible = "nxp,p3t1755",
-		.data = (void *)p3t1755
+		.data = (void *)p3t1755,
 	},
 	{
 		.compatible = "nxp,pct2075",
-		.data = (void *)pct2075
+		.data = (void *)pct2075,
 	},
 	{
 		.compatible = "nuvoton,nct7715",
-		.data = (void *)nct7715
+		.data = (void *)nct7715,
 	},
 	{
 		.compatible = "st,stds75",
-		.data = (void *)stds75
+		.data = (void *)stds75,
 	},
 	{
 		.compatible = "st,stlm75",
-		.data = (void *)stlm75
+		.data = (void *)stlm75,
 	},
 	{
 		.compatible = "microchip,tcn75",
-		.data = (void *)tcn75
+		.data = (void *)tcn75,
 	},
 	{
 		.compatible = "ti,tmp100",
-		.data = (void *)tmp100
+		.data = (void *)tmp100,
 	},
 	{
 		.compatible = "ti,tmp101",
-		.data = (void *)tmp101
+		.data = (void *)tmp101,
 	},
 	{
 		.compatible = "ti,tmp105",
-		.data = (void *)tmp105
+		.data = (void *)tmp105,
 	},
 	{
 		.compatible = "ti,tmp112",
-		.data = (void *)tmp112
+		.data = (void *)tmp112,
 	},
 	{
 		.compatible = "ti,tmp175",
-		.data = (void *)tmp175
+		.data = (void *)tmp175,
 	},
 	{
 		.compatible = "ti,tmp275",
-		.data = (void *)tmp275
+		.data = (void *)tmp275,
 	},
 	{
 		.compatible = "ti,tmp75",
-		.data = (void *)tmp75
+		.data = (void *)tmp75,
 	},
 	{
 		.compatible = "ti,tmp75b",
-		.data = (void *)tmp75b
+		.data = (void *)tmp75b,
 	},
 	{
 		.compatible = "ti,tmp75c",
-		.data = (void *)tmp75c
+		.data = (void *)tmp75c,
 	},
 	{
 		.compatible = "ti,tmp1075",
-		.data = (void *)tmp1075
+		.data = (void *)tmp1075,
 	},
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, lm75_of_match);
 
diff --git a/drivers/hwmon/lm78.c b/drivers/hwmon/lm78.c
index f95d204058d4..97bef7d08262 100644
--- a/drivers/hwmon/lm78.c
+++ b/drivers/hwmon/lm78.c
@@ -649,8 +649,13 @@ static int lm78_i2c_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id lm78_i2c_id[] = {
-	{ .name = "lm78", .driver_data = lm78 },
-	{ .name = "lm79", .driver_data = lm79 },
+	{
+		.name = "lm78",
+		.driver_data = lm78,
+	}, {
+		.name = "lm79",
+		.driver_data = lm79,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, lm78_i2c_id);
diff --git a/drivers/hwmon/lm83.c b/drivers/hwmon/lm83.c
index b2ceb9886058..72e8a5aab3c1 100644
--- a/drivers/hwmon/lm83.c
+++ b/drivers/hwmon/lm83.c
@@ -443,8 +443,13 @@ static int lm83_probe(struct i2c_client *client)
  */
 
 static const struct i2c_device_id lm83_id[] = {
-	{ .name = "lm83", .driver_data = lm83 },
-	{ .name = "lm82", .driver_data = lm82 },
+	{
+		.name = "lm83",
+		.driver_data = lm83,
+	}, {
+		.name = "lm82",
+		.driver_data = lm82,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, lm83_id);
diff --git a/drivers/hwmon/lm85.c b/drivers/hwmon/lm85.c
index 13e728333217..c933f0e98694 100644
--- a/drivers/hwmon/lm85.c
+++ b/drivers/hwmon/lm85.c
@@ -1620,18 +1620,43 @@ static int lm85_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id lm85_id[] = {
-	{ .name = "adm1027", .driver_data = adm1027 },
-	{ .name = "adt7463", .driver_data = adt7463 },
-	{ .name = "adt7468", .driver_data = adt7468 },
-	{ .name = "lm85", .driver_data = lm85 },
-	{ .name = "lm85b", .driver_data = lm85 },
-	{ .name = "lm85c", .driver_data = lm85 },
-	{ .name = "lm96000", .driver_data = lm96000 },
-	{ .name = "emc6d100", .driver_data = emc6d100 },
-	{ .name = "emc6d101", .driver_data = emc6d100 },
-	{ .name = "emc6d102", .driver_data = emc6d102 },
-	{ .name = "emc6d103", .driver_data = emc6d103 },
-	{ .name = "emc6d103s", .driver_data = emc6d103s },
+	{
+		.name = "adm1027",
+		.driver_data = adm1027,
+	}, {
+		.name = "adt7463",
+		.driver_data = adt7463,
+	}, {
+		.name = "adt7468",
+		.driver_data = adt7468,
+	}, {
+		.name = "lm85",
+		.driver_data = lm85,
+	}, {
+		.name = "lm85b",
+		.driver_data = lm85,
+	}, {
+		.name = "lm85c",
+		.driver_data = lm85,
+	}, {
+		.name = "lm96000",
+		.driver_data = lm96000,
+	}, {
+		.name = "emc6d100",
+		.driver_data = emc6d100,
+	}, {
+		.name = "emc6d101",
+		.driver_data = emc6d100,
+	}, {
+		.name = "emc6d102",
+		.driver_data = emc6d102,
+	}, {
+		.name = "emc6d103",
+		.driver_data = emc6d103,
+	}, {
+		.name = "emc6d103s",
+		.driver_data = emc6d103s,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, lm85_id);
@@ -1639,53 +1664,53 @@ MODULE_DEVICE_TABLE(i2c, lm85_id);
 static const struct of_device_id lm85_of_match[] = {
 	{
 		.compatible = "adi,adm1027",
-		.data = (void *)adm1027
+		.data = (void *)adm1027,
 	},
 	{
 		.compatible = "adi,adt7463",
-		.data = (void *)adt7463
+		.data = (void *)adt7463,
 	},
 	{
 		.compatible = "adi,adt7468",
-		.data = (void *)adt7468
+		.data = (void *)adt7468,
 	},
 	{
 		.compatible = "national,lm85",
-		.data = (void *)lm85
+		.data = (void *)lm85,
 	},
 	{
 		.compatible = "national,lm85b",
-		.data = (void *)lm85
+		.data = (void *)lm85,
 	},
 	{
 		.compatible = "national,lm85c",
-		.data = (void *)lm85
+		.data = (void *)lm85,
 	},
 	{
 		.compatible = "ti,lm96000",
-		.data = (void *)lm96000
+		.data = (void *)lm96000,
 	},
 	{
 		.compatible = "smsc,emc6d100",
-		.data = (void *)emc6d100
+		.data = (void *)emc6d100,
 	},
 	{
 		.compatible = "smsc,emc6d101",
-		.data = (void *)emc6d100
+		.data = (void *)emc6d100,
 	},
 	{
 		.compatible = "smsc,emc6d102",
-		.data = (void *)emc6d102
+		.data = (void *)emc6d102,
 	},
 	{
 		.compatible = "smsc,emc6d103",
-		.data = (void *)emc6d103
+		.data = (void *)emc6d103,
 	},
 	{
 		.compatible = "smsc,emc6d103s",
-		.data = (void *)emc6d103s
+		.data = (void *)emc6d103s,
 	},
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, lm85_of_match);
 
diff --git a/drivers/hwmon/lm87.c b/drivers/hwmon/lm87.c
index 2fb20d54295f..79015952ad24 100644
--- a/drivers/hwmon/lm87.c
+++ b/drivers/hwmon/lm87.c
@@ -994,7 +994,7 @@ MODULE_DEVICE_TABLE(i2c, lm87_id);
 static const struct of_device_id lm87_of_match[] = {
 	{ .compatible = "ti,lm87" },
 	{ .compatible = "adi,adm1024" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, lm87_of_match);
 
diff --git a/drivers/hwmon/lm90.c b/drivers/hwmon/lm90.c
index 8fcdc0514c20..c91b1d34b008 100644
--- a/drivers/hwmon/lm90.c
+++ b/drivers/hwmon/lm90.c
@@ -245,54 +245,151 @@ enum chips { adm1023, adm1032, adt7461, adt7461a, adt7481,
  */
 
 static const struct i2c_device_id lm90_id[] = {
-	{ .name = "adm1020", .driver_data = max1617 },
-	{ .name = "adm1021", .driver_data = max1617 },
-	{ .name = "adm1023", .driver_data = adm1023 },
-	{ .name = "adm1032", .driver_data = adm1032 },
-	{ .name = "adt7421", .driver_data = adt7461a },
-	{ .name = "adt7461", .driver_data = adt7461 },
-	{ .name = "adt7461a", .driver_data = adt7461a },
-	{ .name = "adt7481", .driver_data = adt7481 },
-	{ .name = "adt7482", .driver_data = adt7481 },
-	{ .name = "adt7483a", .driver_data = adt7481 },
-	{ .name = "g781", .driver_data = g781 },
-	{ .name = "gl523sm", .driver_data = max1617 },
-	{ .name = "lm84", .driver_data = lm84 },
-	{ .name = "lm86", .driver_data = lm90 },
-	{ .name = "lm89", .driver_data = lm90 },
-	{ .name = "lm90", .driver_data = lm90 },
-	{ .name = "lm99", .driver_data = lm99 },
-	{ .name = "max1617", .driver_data = max1617 },
-	{ .name = "max6642", .driver_data = max6642 },
-	{ .name = "max6646", .driver_data = max6646 },
-	{ .name = "max6647", .driver_data = max6646 },
-	{ .name = "max6648", .driver_data = max6648 },
-	{ .name = "max6649", .driver_data = max6646 },
-	{ .name = "max6654", .driver_data = max6654 },
-	{ .name = "max6657", .driver_data = max6657 },
-	{ .name = "max6658", .driver_data = max6657 },
-	{ .name = "max6659", .driver_data = max6659 },
-	{ .name = "max6680", .driver_data = max6680 },
-	{ .name = "max6681", .driver_data = max6680 },
-	{ .name = "max6690", .driver_data = max6654 },
-	{ .name = "max6692", .driver_data = max6648 },
-	{ .name = "max6695", .driver_data = max6696 },
-	{ .name = "max6696", .driver_data = max6696 },
-	{ .name = "mc1066", .driver_data = max1617 },
-	{ .name = "nct1008", .driver_data = adt7461a },
-	{ .name = "nct210", .driver_data = nct210 },
-	{ .name = "nct214", .driver_data = nct72 },
-	{ .name = "nct218", .driver_data = nct72 },
-	{ .name = "nct72", .driver_data = nct72 },
-	{ .name = "nct7716", .driver_data = nct7716 },
-	{ .name = "nct7717", .driver_data = nct7717 },
-	{ .name = "nct7718", .driver_data = nct7718 },
-	{ .name = "ne1618", .driver_data = ne1618 },
-	{ .name = "w83l771", .driver_data = w83l771 },
-	{ .name = "sa56004", .driver_data = sa56004 },
-	{ .name = "thmc10", .driver_data = max1617 },
-	{ .name = "tmp451", .driver_data = tmp451 },
-	{ .name = "tmp461", .driver_data = tmp461 },
+	{
+		.name = "adm1020",
+		.driver_data = max1617,
+	}, {
+		.name = "adm1021",
+		.driver_data = max1617,
+	}, {
+		.name = "adm1023",
+		.driver_data = adm1023,
+	}, {
+		.name = "adm1032",
+		.driver_data = adm1032,
+	}, {
+		.name = "adt7421",
+		.driver_data = adt7461a,
+	}, {
+		.name = "adt7461",
+		.driver_data = adt7461,
+	}, {
+		.name = "adt7461a",
+		.driver_data = adt7461a,
+	}, {
+		.name = "adt7481",
+		.driver_data = adt7481,
+	}, {
+		.name = "adt7482",
+		.driver_data = adt7481,
+	}, {
+		.name = "adt7483a",
+		.driver_data = adt7481,
+	}, {
+		.name = "g781",
+		.driver_data = g781,
+	}, {
+		.name = "gl523sm",
+		.driver_data = max1617,
+	}, {
+		.name = "lm84",
+		.driver_data = lm84,
+	}, {
+		.name = "lm86",
+		.driver_data = lm90,
+	}, {
+		.name = "lm89",
+		.driver_data = lm90,
+	}, {
+		.name = "lm90",
+		.driver_data = lm90,
+	}, {
+		.name = "lm99",
+		.driver_data = lm99,
+	}, {
+		.name = "max1617",
+		.driver_data = max1617,
+	}, {
+		.name = "max6642",
+		.driver_data = max6642,
+	}, {
+		.name = "max6646",
+		.driver_data = max6646,
+	}, {
+		.name = "max6647",
+		.driver_data = max6646,
+	}, {
+		.name = "max6648",
+		.driver_data = max6648,
+	}, {
+		.name = "max6649",
+		.driver_data = max6646,
+	}, {
+		.name = "max6654",
+		.driver_data = max6654,
+	}, {
+		.name = "max6657",
+		.driver_data = max6657,
+	}, {
+		.name = "max6658",
+		.driver_data = max6657,
+	}, {
+		.name = "max6659",
+		.driver_data = max6659,
+	}, {
+		.name = "max6680",
+		.driver_data = max6680,
+	}, {
+		.name = "max6681",
+		.driver_data = max6680,
+	}, {
+		.name = "max6690",
+		.driver_data = max6654,
+	}, {
+		.name = "max6692",
+		.driver_data = max6648,
+	}, {
+		.name = "max6695",
+		.driver_data = max6696,
+	}, {
+		.name = "max6696",
+		.driver_data = max6696,
+	}, {
+		.name = "mc1066",
+		.driver_data = max1617,
+	}, {
+		.name = "nct1008",
+		.driver_data = adt7461a,
+	}, {
+		.name = "nct210",
+		.driver_data = nct210,
+	}, {
+		.name = "nct214",
+		.driver_data = nct72,
+	}, {
+		.name = "nct218",
+		.driver_data = nct72,
+	}, {
+		.name = "nct72",
+		.driver_data = nct72,
+	}, {
+		.name = "nct7716",
+		.driver_data = nct7716,
+	}, {
+		.name = "nct7717",
+		.driver_data = nct7717,
+	}, {
+		.name = "nct7718",
+		.driver_data = nct7718,
+	}, {
+		.name = "ne1618",
+		.driver_data = ne1618,
+	}, {
+		.name = "w83l771",
+		.driver_data = w83l771,
+	}, {
+		.name = "sa56004",
+		.driver_data = sa56004,
+	}, {
+		.name = "thmc10",
+		.driver_data = max1617,
+	}, {
+		.name = "tmp451",
+		.driver_data = tmp451,
+	}, {
+		.name = "tmp461",
+		.driver_data = tmp461,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, lm90_id);
@@ -300,129 +397,129 @@ MODULE_DEVICE_TABLE(i2c, lm90_id);
 static const struct of_device_id lm90_of_match[] = {
 	{
 		.compatible = "adi,adm1032",
-		.data = (void *)adm1032
+		.data = (void *)adm1032,
 	},
 	{
 		.compatible = "adi,adt7461",
-		.data = (void *)adt7461
+		.data = (void *)adt7461,
 	},
 	{
 		.compatible = "adi,adt7461a",
-		.data = (void *)adt7461a
+		.data = (void *)adt7461a,
 	},
 	{
 		.compatible = "adi,adt7481",
-		.data = (void *)adt7481
+		.data = (void *)adt7481,
 	},
 	{
 		.compatible = "gmt,g781",
-		.data = (void *)g781
+		.data = (void *)g781,
 	},
 	{
 		.compatible = "national,lm90",
-		.data = (void *)lm90
+		.data = (void *)lm90,
 	},
 	{
 		.compatible = "national,lm86",
-		.data = (void *)lm90
+		.data = (void *)lm90,
 	},
 	{
 		.compatible = "national,lm89",
-		.data = (void *)lm90
+		.data = (void *)lm90,
 	},
 	{
 		.compatible = "national,lm99",
-		.data = (void *)lm99
+		.data = (void *)lm99,
 	},
 	{
 		.compatible = "dallas,max6646",
-		.data = (void *)max6646
+		.data = (void *)max6646,
 	},
 	{
 		.compatible = "dallas,max6647",
-		.data = (void *)max6646
+		.data = (void *)max6646,
 	},
 	{
 		.compatible = "dallas,max6649",
-		.data = (void *)max6646
+		.data = (void *)max6646,
 	},
 	{
 		.compatible = "dallas,max6654",
-		.data = (void *)max6654
+		.data = (void *)max6654,
 	},
 	{
 		.compatible = "dallas,max6657",
-		.data = (void *)max6657
+		.data = (void *)max6657,
 	},
 	{
 		.compatible = "dallas,max6658",
-		.data = (void *)max6657
+		.data = (void *)max6657,
 	},
 	{
 		.compatible = "dallas,max6659",
-		.data = (void *)max6659
+		.data = (void *)max6659,
 	},
 	{
 		.compatible = "dallas,max6680",
-		.data = (void *)max6680
+		.data = (void *)max6680,
 	},
 	{
 		.compatible = "dallas,max6681",
-		.data = (void *)max6680
+		.data = (void *)max6680,
 	},
 	{
 		.compatible = "dallas,max6695",
-		.data = (void *)max6696
+		.data = (void *)max6696,
 	},
 	{
 		.compatible = "dallas,max6696",
-		.data = (void *)max6696
+		.data = (void *)max6696,
 	},
 	{
 		.compatible = "onnn,nct1008",
-		.data = (void *)adt7461a
+		.data = (void *)adt7461a,
 	},
 	{
 		.compatible = "onnn,nct214",
-		.data = (void *)nct72
+		.data = (void *)nct72,
 	},
 	{
 		.compatible = "onnn,nct218",
-		.data = (void *)nct72
+		.data = (void *)nct72,
 	},
 	{
 		.compatible = "onnn,nct72",
-		.data = (void *)nct72
+		.data = (void *)nct72,
 	},
 	{
 		.compatible = "nuvoton,nct7716",
-		.data = (void *)nct7716
+		.data = (void *)nct7716,
 	},
 	{
 		.compatible = "nuvoton,nct7717",
-		.data = (void *)nct7717
+		.data = (void *)nct7717,
 	},
 	{
 		.compatible = "nuvoton,nct7718",
-		.data = (void *)nct7718
+		.data = (void *)nct7718,
 	},
 	{
 		.compatible = "winbond,w83l771",
-		.data = (void *)w83l771
+		.data = (void *)w83l771,
 	},
 	{
 		.compatible = "nxp,sa56004",
-		.data = (void *)sa56004
+		.data = (void *)sa56004,
 	},
 	{
 		.compatible = "ti,tmp451",
-		.data = (void *)tmp451
+		.data = (void *)tmp451,
 	},
 	{
 		.compatible = "ti,tmp461",
-		.data = (void *)tmp461
+		.data = (void *)tmp461,
 	},
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, lm90_of_match);
 
diff --git a/drivers/hwmon/lm92.c b/drivers/hwmon/lm92.c
index a6cbacea2ddc..48eeefc7326f 100644
--- a/drivers/hwmon/lm92.c
+++ b/drivers/hwmon/lm92.c
@@ -407,8 +407,13 @@ static int lm92_probe(struct i2c_client *client)
 
 /* .driver_data is limit register resolution */
 static const struct i2c_device_id lm92_id[] = {
-	{ .name = "lm92", .driver_data = 13 },
-	{ .name = "max6635", .driver_data = 9 },
+	{
+		.name = "lm92",
+		.driver_data = 13,
+	}, {
+		.name = "max6635",
+		.driver_data = 9,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, lm92_id);
diff --git a/drivers/hwmon/lm95234.c b/drivers/hwmon/lm95234.c
index 4cb0681a58c5..fde654258b4d 100644
--- a/drivers/hwmon/lm95234.c
+++ b/drivers/hwmon/lm95234.c
@@ -532,8 +532,13 @@ static int lm95234_probe(struct i2c_client *client)
 
 /* Driver data (common to all clients) */
 static const struct i2c_device_id lm95234_id[] = {
-	{ .name = "lm95233", .driver_data = lm95233 },
-	{ .name = "lm95234", .driver_data = lm95234 },
+	{
+		.name = "lm95233",
+		.driver_data = lm95233,
+	}, {
+		.name = "lm95234",
+		.driver_data = lm95234,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, lm95234_id);
diff --git a/drivers/hwmon/lm95245.c b/drivers/hwmon/lm95245.c
index 3d37d2344222..966803a1f2e6 100644
--- a/drivers/hwmon/lm95245.c
+++ b/drivers/hwmon/lm95245.c
@@ -555,7 +555,7 @@ MODULE_DEVICE_TABLE(i2c, lm95245_id);
 static const struct of_device_id lm95245_of_match[] = {
 	{ .compatible = "national,lm95235" },
 	{ .compatible = "national,lm95245" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, lm95245_of_match);
 
diff --git a/drivers/hwmon/lochnagar-hwmon.c b/drivers/hwmon/lochnagar-hwmon.c
index 24a255d4c46b..8fb5f99a104b 100644
--- a/drivers/hwmon/lochnagar-hwmon.c
+++ b/drivers/hwmon/lochnagar-hwmon.c
@@ -353,7 +353,7 @@ static const struct hwmon_chip_info lochnagar_chip_info = {
 
 static const struct of_device_id lochnagar_of_match[] = {
 	{ .compatible = "cirrus,lochnagar2-hwmon" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, lochnagar_of_match);
 
diff --git a/drivers/hwmon/ltc2945.c b/drivers/hwmon/ltc2945.c
index 605e69b55730..37ab0f0e49be 100644
--- a/drivers/hwmon/ltc2945.c
+++ b/drivers/hwmon/ltc2945.c
@@ -511,7 +511,6 @@ static const struct i2c_device_id ltc2945_id[] = {
 	{ .name = "ltc2945" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, ltc2945_id);
 
 static struct i2c_driver ltc2945_driver = {
diff --git a/drivers/hwmon/ltc2947-core.c b/drivers/hwmon/ltc2947-core.c
index d3b5a8f6af1c..89185b07e429 100644
--- a/drivers/hwmon/ltc2947-core.c
+++ b/drivers/hwmon/ltc2947-core.c
@@ -1130,7 +1130,7 @@ EXPORT_SIMPLE_DEV_PM_OPS(ltc2947_pm_ops, ltc2947_suspend, ltc2947_resume);
 
 const struct of_device_id ltc2947_of_match[] = {
 	{ .compatible = "adi,ltc2947" },
-	{}
+	{ }
 };
 EXPORT_SYMBOL_GPL(ltc2947_of_match);
 MODULE_DEVICE_TABLE(of, ltc2947_of_match);
diff --git a/drivers/hwmon/ltc4151.c b/drivers/hwmon/ltc4151.c
index 88a3e6d13d44..42655cf1cdf5 100644
--- a/drivers/hwmon/ltc4151.c
+++ b/drivers/hwmon/ltc4151.c
@@ -197,7 +197,7 @@ MODULE_DEVICE_TABLE(i2c, ltc4151_id);
 
 static const struct of_device_id ltc4151_match[] = {
 	{ .compatible = "lltc,ltc4151" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ltc4151_match);
 
diff --git a/drivers/hwmon/ltc4222.c b/drivers/hwmon/ltc4222.c
index 4fc69be5f2bc..7e030b938d16 100644
--- a/drivers/hwmon/ltc4222.c
+++ b/drivers/hwmon/ltc4222.c
@@ -203,7 +203,6 @@ static const struct i2c_device_id ltc4222_id[] = {
 	{ .name = "ltc4222" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, ltc4222_id);
 
 static struct i2c_driver ltc4222_driver = {
diff --git a/drivers/hwmon/ltc4260.c b/drivers/hwmon/ltc4260.c
index 37a85125d619..61533a43f70f 100644
--- a/drivers/hwmon/ltc4260.c
+++ b/drivers/hwmon/ltc4260.c
@@ -166,7 +166,6 @@ static const struct i2c_device_id ltc4260_id[] = {
 	{ .name = "ltc4260" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, ltc4260_id);
 
 static struct i2c_driver ltc4260_driver = {
diff --git a/drivers/hwmon/ltc4261.c b/drivers/hwmon/ltc4261.c
index 6c0f5fd2136d..189d684b3f4e 100644
--- a/drivers/hwmon/ltc4261.c
+++ b/drivers/hwmon/ltc4261.c
@@ -226,7 +226,6 @@ static const struct i2c_device_id ltc4261_id[] = {
 	{ .name = "ltc4261" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, ltc4261_id);
 
 /* This is the driver that will be inserted */
diff --git a/drivers/hwmon/ltc4282.c b/drivers/hwmon/ltc4282.c
index 7b3f08bd4960..269bd982757d 100644
--- a/drivers/hwmon/ltc4282.c
+++ b/drivers/hwmon/ltc4282.c
@@ -1695,7 +1695,7 @@ static int ltc4282_probe(struct i2c_client *i2c)
 
 static const struct of_device_id ltc4282_of_match[] = {
 	{ .compatible = "adi,ltc4282" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ltc4282_of_match);
 
diff --git a/drivers/hwmon/ltq-cputemp.c b/drivers/hwmon/ltq-cputemp.c
index b3424d72cb2b..5b397e6e36a2 100644
--- a/drivers/hwmon/ltq-cputemp.c
+++ b/drivers/hwmon/ltq-cputemp.c
@@ -114,7 +114,7 @@ static int ltq_cputemp_probe(struct platform_device *pdev)
 
 const struct of_device_id ltq_cputemp_match[] = {
 	{ .compatible = "lantiq,cputemp" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ltq_cputemp_match);
 
diff --git a/drivers/hwmon/macsmc-hwmon.c b/drivers/hwmon/macsmc-hwmon.c
index 1321831fc59e..171d9faad4b0 100644
--- a/drivers/hwmon/macsmc-hwmon.c
+++ b/drivers/hwmon/macsmc-hwmon.c
@@ -838,7 +838,7 @@ static int macsmc_hwmon_probe(struct platform_device *pdev)
 
 static const struct of_device_id macsmc_hwmon_of_table[] = {
 	{ .compatible = "apple,smc-hwmon" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, macsmc_hwmon_of_table);
 
diff --git a/drivers/hwmon/max1111.c b/drivers/hwmon/max1111.c
index a3c5f335abc8..233b2babf772 100644
--- a/drivers/hwmon/max1111.c
+++ b/drivers/hwmon/max1111.c
@@ -269,11 +269,20 @@ static void max1111_remove(struct spi_device *spi)
 }
 
 static const struct spi_device_id max1111_ids[] = {
-	{ .name = "max1110", .driver_data = max1110 },
-	{ .name = "max1111", .driver_data = max1111 },
-	{ .name = "max1112", .driver_data = max1112 },
-	{ .name = "max1113", .driver_data = max1113 },
-	{ },
+	{
+		.name = "max1110",
+		.driver_data = max1110,
+	}, {
+		.name = "max1111",
+		.driver_data = max1111,
+	}, {
+		.name = "max1112",
+		.driver_data = max1112,
+	}, {
+		.name = "max1113",
+		.driver_data = max1113,
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(spi, max1111_ids);
 
diff --git a/drivers/hwmon/max16065.c b/drivers/hwmon/max16065.c
index 987b6b6e906d..866f53dae8d9 100644
--- a/drivers/hwmon/max16065.c
+++ b/drivers/hwmon/max16065.c
@@ -593,15 +593,27 @@ static int max16065_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id max16065_id[] = {
-	{ .name = "max16065", .driver_data = max16065 },
-	{ .name = "max16066", .driver_data = max16066 },
-	{ .name = "max16067", .driver_data = max16067 },
-	{ .name = "max16068", .driver_data = max16068 },
-	{ .name = "max16070", .driver_data = max16070 },
-	{ .name = "max16071", .driver_data = max16071 },
+	{
+		.name = "max16065",
+		.driver_data = max16065,
+	}, {
+		.name = "max16066",
+		.driver_data = max16066,
+	}, {
+		.name = "max16067",
+		.driver_data = max16067,
+	}, {
+		.name = "max16068",
+		.driver_data = max16068,
+	}, {
+		.name = "max16070",
+		.driver_data = max16070,
+	}, {
+		.name = "max16071",
+		.driver_data = max16071,
+	},
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, max16065_id);
 
 /* This is the driver that will be inserted */
diff --git a/drivers/hwmon/max1619.c b/drivers/hwmon/max1619.c
index 77ef39e8ae7e..44b066aa0990 100644
--- a/drivers/hwmon/max1619.c
+++ b/drivers/hwmon/max1619.c
@@ -373,10 +373,9 @@ MODULE_DEVICE_TABLE(i2c, max1619_id);
 
 #ifdef CONFIG_OF
 static const struct of_device_id max1619_of_match[] = {
-	{ .compatible = "maxim,max1619", },
-	{},
+	{ .compatible = "maxim,max1619" },
+	{ }
 };
-
 MODULE_DEVICE_TABLE(of, max1619_of_match);
 #endif
 
diff --git a/drivers/hwmon/max1668.c b/drivers/hwmon/max1668.c
index 6a31cef98ff3..08e4107ffa2d 100644
--- a/drivers/hwmon/max1668.c
+++ b/drivers/hwmon/max1668.c
@@ -293,9 +293,16 @@ static int max1668_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id max1668_id[] = {
-	{ .name = "max1668", .driver_data = 5 },
-	{ .name = "max1805", .driver_data = 3 },
-	{ .name = "max1989", .driver_data = 5 },
+	{
+		.name = "max1668",
+		.driver_data = 5,
+	}, {
+		.name = "max1805",
+		.driver_data = 3,
+	}, {
+		.name = "max1989",
+		.driver_data = 5,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, max1668_id);
diff --git a/drivers/hwmon/max31730.c b/drivers/hwmon/max31730.c
index f325e46cb3cf..59eb5ac17bf7 100644
--- a/drivers/hwmon/max31730.c
+++ b/drivers/hwmon/max31730.c
@@ -354,7 +354,7 @@ static const struct of_device_id max31730_of_match[] = {
 	{
 		.compatible = "maxim,max31730",
 	},
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, max31730_of_match);
 
diff --git a/drivers/hwmon/max31760.c b/drivers/hwmon/max31760.c
index cf9ee0ed1389..3253abe711e7 100644
--- a/drivers/hwmon/max31760.c
+++ b/drivers/hwmon/max31760.c
@@ -551,7 +551,7 @@ static int max31760_probe(struct i2c_client *client)
 }
 
 static const struct of_device_id max31760_of_match[] = {
-	{.compatible = "adi,max31760"},
+	{ .compatible = "adi,max31760" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, max31760_of_match);
diff --git a/drivers/hwmon/max31827.c b/drivers/hwmon/max31827.c
index 5abf6d9229c6..6953e146fd9b 100644
--- a/drivers/hwmon/max31827.c
+++ b/drivers/hwmon/max31827.c
@@ -463,9 +463,16 @@ static struct attribute *max31827_attrs[] = {
 ATTRIBUTE_GROUPS(max31827);
 
 static const struct i2c_device_id max31827_i2c_ids[] = {
-	{ .name = "max31827", .driver_data = max31827 },
-	{ .name = "max31828", .driver_data = max31828 },
-	{ .name = "max31829", .driver_data = max31829 },
+	{
+		.name = "max31827",
+		.driver_data = max31827,
+	}, {
+		.name = "max31828",
+		.driver_data = max31828,
+	}, {
+		.name = "max31829",
+		.driver_data = max31829,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, max31827_i2c_ids);
@@ -616,15 +623,15 @@ static int max31827_probe(struct i2c_client *client)
 static const struct of_device_id max31827_of_match[] = {
 	{
 		.compatible = "adi,max31827",
-		.data = (void *)max31827
+		.data = (void *)max31827,
 	},
 	{
 		.compatible = "adi,max31828",
-		.data = (void *)max31828
+		.data = (void *)max31828,
 	},
 	{
 		.compatible = "adi,max31829",
-		.data = (void *)max31829
+		.data = (void *)max31829,
 	},
 	{ }
 };
diff --git a/drivers/hwmon/max6639.c b/drivers/hwmon/max6639.c
index a32e0722b27b..1effc19b51c3 100644
--- a/drivers/hwmon/max6639.c
+++ b/drivers/hwmon/max6639.c
@@ -783,14 +783,13 @@ static const struct i2c_device_id max6639_id[] = {
 	{ .name = "max6639" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, max6639_id);
 
 static DEFINE_SIMPLE_DEV_PM_OPS(max6639_pm_ops, max6639_suspend, max6639_resume);
 
 static const struct of_device_id max6639_of_match[] = {
-	{ .compatible = "maxim,max6639", },
-	{ },
+	{ .compatible = "maxim,max6639" },
+	{ }
 };
 
 static struct i2c_driver max6639_driver = {
diff --git a/drivers/hwmon/max6650.c b/drivers/hwmon/max6650.c
index 29a31b2f32f8..22239630e2b8 100644
--- a/drivers/hwmon/max6650.c
+++ b/drivers/hwmon/max6650.c
@@ -128,13 +128,13 @@ static const u8 tach_reg[] = {
 static const struct of_device_id max6650_dt_match[] = {
 	{
 		.compatible = "maxim,max6650",
-		.data = (void *)1
+		.data = (void *)1,
 	},
 	{
 		.compatible = "maxim,max6651",
-		.data = (void *)4
+		.data = (void *)4,
 	},
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, max6650_dt_match);
 
@@ -808,8 +808,13 @@ static int max6650_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id max6650_id[] = {
-	{ .name = "max6650", .driver_data = 1 },
-	{ .name = "max6651", .driver_data = 4 },
+	{
+		.name = "max6650",
+		.driver_data = 1,
+	}, {
+		.name = "max6651",
+		.driver_data = 4,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, max6650_id);
diff --git a/drivers/hwmon/max6697.c b/drivers/hwmon/max6697.c
index 9fdfcc8e706c..640f017f66ca 100644
--- a/drivers/hwmon/max6697.c
+++ b/drivers/hwmon/max6697.c
@@ -564,16 +564,37 @@ static int max6697_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id max6697_id[] = {
-	{ .name = "max6581", .driver_data = max6581 },
-	{ .name = "max6602", .driver_data = max6602 },
-	{ .name = "max6622", .driver_data = max6622 },
-	{ .name = "max6636", .driver_data = max6636 },
-	{ .name = "max6689", .driver_data = max6689 },
-	{ .name = "max6693", .driver_data = max6693 },
-	{ .name = "max6694", .driver_data = max6694 },
-	{ .name = "max6697", .driver_data = max6697 },
-	{ .name = "max6698", .driver_data = max6698 },
-	{ .name = "max6699", .driver_data = max6699 },
+	{
+		.name = "max6581",
+		.driver_data = max6581,
+	}, {
+		.name = "max6602",
+		.driver_data = max6602,
+	}, {
+		.name = "max6622",
+		.driver_data = max6622,
+	}, {
+		.name = "max6636",
+		.driver_data = max6636,
+	}, {
+		.name = "max6689",
+		.driver_data = max6689,
+	}, {
+		.name = "max6693",
+		.driver_data = max6693,
+	}, {
+		.name = "max6694",
+		.driver_data = max6694,
+	}, {
+		.name = "max6697",
+		.driver_data = max6697,
+	}, {
+		.name = "max6698",
+		.driver_data = max6698,
+	}, {
+		.name = "max6699",
+		.driver_data = max6699,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, max6697_id);
@@ -581,45 +602,45 @@ MODULE_DEVICE_TABLE(i2c, max6697_id);
 static const struct of_device_id max6697_of_match[] = {
 	{
 		.compatible = "maxim,max6581",
-		.data = (void *)max6581
+		.data = (void *)max6581,
 	},
 	{
 		.compatible = "maxim,max6602",
-		.data = (void *)max6602
+		.data = (void *)max6602,
 	},
 	{
 		.compatible = "maxim,max6622",
-		.data = (void *)max6622
+		.data = (void *)max6622,
 	},
 	{
 		.compatible = "maxim,max6636",
-		.data = (void *)max6636
+		.data = (void *)max6636,
 	},
 	{
 		.compatible = "maxim,max6689",
-		.data = (void *)max6689
+		.data = (void *)max6689,
 	},
 	{
 		.compatible = "maxim,max6693",
-		.data = (void *)max6693
+		.data = (void *)max6693,
 	},
 	{
 		.compatible = "maxim,max6694",
-		.data = (void *)max6694
+		.data = (void *)max6694,
 	},
 	{
 		.compatible = "maxim,max6697",
-		.data = (void *)max6697
+		.data = (void *)max6697,
 	},
 	{
 		.compatible = "maxim,max6698",
-		.data = (void *)max6698
+		.data = (void *)max6698,
 	},
 	{
 		.compatible = "maxim,max6699",
-		.data = (void *)max6699
+		.data = (void *)max6699,
 	},
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, max6697_of_match);
 
diff --git a/drivers/hwmon/mc13783-adc.c b/drivers/hwmon/mc13783-adc.c
index dac08f7ab387..028f2539fc7b 100644
--- a/drivers/hwmon/mc13783-adc.c
+++ b/drivers/hwmon/mc13783-adc.c
@@ -307,9 +307,8 @@ static const struct platform_device_id mc13783_adc_idtable[] = {
 	}, {
 		.name = "mc13892-adc",
 		.driver_data = MC13783_ADC_BPDIV2,
-	}, {
-		/* sentinel */
-	}
+	},
+	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(platform, mc13783_adc_idtable);
 
diff --git a/drivers/hwmon/mc34vr500.c b/drivers/hwmon/mc34vr500.c
index 84ec1f94d42d..93fa25e09d7d 100644
--- a/drivers/hwmon/mc34vr500.c
+++ b/drivers/hwmon/mc34vr500.c
@@ -242,7 +242,7 @@ MODULE_DEVICE_TABLE(i2c, mc34vr500_id);
 
 static const struct of_device_id mc34vr500_of_match[] = {
 	{ .compatible = "nxp,mc34vr500" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mc34vr500_of_match);
 
diff --git a/drivers/hwmon/mcp3021.c b/drivers/hwmon/mcp3021.c
index 9e6dabb52c18..db76d556d35f 100644
--- a/drivers/hwmon/mcp3021.c
+++ b/drivers/hwmon/mcp3021.c
@@ -167,15 +167,25 @@ static int mcp3021_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id mcp3021_id[] = {
-	{ .name = "mcp3021", .driver_data = mcp3021 },
-	{ .name = "mcp3221", .driver_data = mcp3221 },
+	{
+		.name = "mcp3021",
+		.driver_data = mcp3021,
+	}, {
+		.name = "mcp3221",
+		.driver_data = mcp3221,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, mcp3021_id);
 
 static const struct of_device_id of_mcp3021_match[] = {
-	{ .compatible = "microchip,mcp3021", .data = (void *)mcp3021 },
-	{ .compatible = "microchip,mcp3221", .data = (void *)mcp3221 },
+	{
+		.compatible = "microchip,mcp3021",
+		.data = (void *)mcp3021,
+	}, {
+		.compatible = "microchip,mcp3221",
+		.data = (void *)mcp3221,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(of, of_mcp3021_match);
diff --git a/drivers/hwmon/mcp9982.c b/drivers/hwmon/mcp9982.c
index 0c0f5304d29f..e82675f85bcc 100644
--- a/drivers/hwmon/mcp9982.c
+++ b/drivers/hwmon/mcp9982.c
@@ -955,16 +955,37 @@ static int mcp9982_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id mcp9982_id[] = {
-	{ .name = "mcp9933", .driver_data = (kernel_ulong_t)&mcp9933_chip_config },
-	{ .name = "mcp9933d", .driver_data = (kernel_ulong_t)&mcp9933d_chip_config },
-	{ .name = "mcp9982", .driver_data = (kernel_ulong_t)&mcp9982_chip_config },
-	{ .name = "mcp9982d", .driver_data = (kernel_ulong_t)&mcp9982d_chip_config },
-	{ .name = "mcp9983", .driver_data = (kernel_ulong_t)&mcp9983_chip_config },
-	{ .name = "mcp9983d", .driver_data = (kernel_ulong_t)&mcp9983d_chip_config },
-	{ .name = "mcp9984", .driver_data = (kernel_ulong_t)&mcp9984_chip_config },
-	{ .name = "mcp9984d", .driver_data = (kernel_ulong_t)&mcp9984d_chip_config },
-	{ .name = "mcp9985", .driver_data = (kernel_ulong_t)&mcp9985_chip_config },
-	{ .name = "mcp9985d", .driver_data = (kernel_ulong_t)&mcp9985d_chip_config },
+	{
+		.name = "mcp9933",
+		.driver_data = (kernel_ulong_t)&mcp9933_chip_config,
+	}, {
+		.name = "mcp9933d",
+		.driver_data = (kernel_ulong_t)&mcp9933d_chip_config,
+	}, {
+		.name = "mcp9982",
+		.driver_data = (kernel_ulong_t)&mcp9982_chip_config,
+	}, {
+		.name = "mcp9982d",
+		.driver_data = (kernel_ulong_t)&mcp9982d_chip_config,
+	}, {
+		.name = "mcp9983",
+		.driver_data = (kernel_ulong_t)&mcp9983_chip_config,
+	}, {
+		.name = "mcp9983d",
+		.driver_data = (kernel_ulong_t)&mcp9983d_chip_config,
+	}, {
+		.name = "mcp9984",
+		.driver_data = (kernel_ulong_t)&mcp9984_chip_config,
+	}, {
+		.name = "mcp9984d",
+		.driver_data = (kernel_ulong_t)&mcp9984d_chip_config,
+	}, {
+		.name = "mcp9985",
+		.driver_data = (kernel_ulong_t)&mcp9985_chip_config,
+	}, {
+		.name = "mcp9985d",
+		.driver_data = (kernel_ulong_t)&mcp9985d_chip_config,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, mcp9982_id);
diff --git a/drivers/hwmon/nct6775-i2c.c b/drivers/hwmon/nct6775-i2c.c
index e6837b815f7d..ee57b946f41a 100644
--- a/drivers/hwmon/nct6775-i2c.c
+++ b/drivers/hwmon/nct6775-i2c.c
@@ -75,37 +75,91 @@ static int nct6775_i2c_write(void *ctx, unsigned int reg, unsigned int value)
 }
 
 static const struct of_device_id nct6775_i2c_of_match[] = {
-	{ .compatible = "nuvoton,nct6106", .data = (void *)nct6106, },
-	{ .compatible = "nuvoton,nct6116", .data = (void *)nct6116, },
-	{ .compatible = "nuvoton,nct6775", .data = (void *)nct6775, },
-	{ .compatible = "nuvoton,nct6776", .data = (void *)nct6776, },
-	{ .compatible = "nuvoton,nct6779", .data = (void *)nct6779, },
-	{ .compatible = "nuvoton,nct6791", .data = (void *)nct6791, },
-	{ .compatible = "nuvoton,nct6792", .data = (void *)nct6792, },
-	{ .compatible = "nuvoton,nct6793", .data = (void *)nct6793, },
-	{ .compatible = "nuvoton,nct6795", .data = (void *)nct6795, },
-	{ .compatible = "nuvoton,nct6796", .data = (void *)nct6796, },
-	{ .compatible = "nuvoton,nct6797", .data = (void *)nct6797, },
-	{ .compatible = "nuvoton,nct6798", .data = (void *)nct6798, },
-	{ .compatible = "nuvoton,nct6799", .data = (void *)nct6799, },
-	{ },
+	{
+		.compatible = "nuvoton,nct6106",
+		.data = (void *)nct6106,
+	}, {
+		.compatible = "nuvoton,nct6116",
+		.data = (void *)nct6116,
+	}, {
+		.compatible = "nuvoton,nct6775",
+		.data = (void *)nct6775,
+	}, {
+		.compatible = "nuvoton,nct6776",
+		.data = (void *)nct6776,
+	}, {
+		.compatible = "nuvoton,nct6779",
+		.data = (void *)nct6779,
+	}, {
+		.compatible = "nuvoton,nct6791",
+		.data = (void *)nct6791,
+	}, {
+		.compatible = "nuvoton,nct6792",
+		.data = (void *)nct6792,
+	}, {
+		.compatible = "nuvoton,nct6793",
+		.data = (void *)nct6793,
+	}, {
+		.compatible = "nuvoton,nct6795",
+		.data = (void *)nct6795,
+	}, {
+		.compatible = "nuvoton,nct6796",
+		.data = (void *)nct6796,
+	}, {
+		.compatible = "nuvoton,nct6797",
+		.data = (void *)nct6797,
+	}, {
+		.compatible = "nuvoton,nct6798",
+		.data = (void *)nct6798,
+	}, {
+		.compatible = "nuvoton,nct6799",
+		.data = (void *)nct6799,
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, nct6775_i2c_of_match);
 
 static const struct i2c_device_id nct6775_i2c_id[] = {
-	{ .name = "nct6106", .driver_data = nct6106 },
-	{ .name = "nct6116", .driver_data = nct6116 },
-	{ .name = "nct6775", .driver_data = nct6775 },
-	{ .name = "nct6776", .driver_data = nct6776 },
-	{ .name = "nct6779", .driver_data = nct6779 },
-	{ .name = "nct6791", .driver_data = nct6791 },
-	{ .name = "nct6792", .driver_data = nct6792 },
-	{ .name = "nct6793", .driver_data = nct6793 },
-	{ .name = "nct6795", .driver_data = nct6795 },
-	{ .name = "nct6796", .driver_data = nct6796 },
-	{ .name = "nct6797", .driver_data = nct6797 },
-	{ .name = "nct6798", .driver_data = nct6798 },
-	{ .name = "nct6799", .driver_data = nct6799 },
+	{
+		.name = "nct6106",
+		.driver_data = nct6106,
+	}, {
+		.name = "nct6116",
+		.driver_data = nct6116,
+	}, {
+		.name = "nct6775",
+		.driver_data = nct6775,
+	}, {
+		.name = "nct6776",
+		.driver_data = nct6776,
+	}, {
+		.name = "nct6779",
+		.driver_data = nct6779,
+	}, {
+		.name = "nct6791",
+		.driver_data = nct6791,
+	}, {
+		.name = "nct6792",
+		.driver_data = nct6792,
+	}, {
+		.name = "nct6793",
+		.driver_data = nct6793,
+	}, {
+		.name = "nct6795",
+		.driver_data = nct6795,
+	}, {
+		.name = "nct6796",
+		.driver_data = nct6796,
+	}, {
+		.name = "nct6797",
+		.driver_data = nct6797,
+	}, {
+		.name = "nct6798",
+		.driver_data = nct6798,
+	}, {
+		.name = "nct6799",
+		.driver_data = nct6799,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, nct6775_i2c_id);
diff --git a/drivers/hwmon/nct7363.c b/drivers/hwmon/nct7363.c
index d5e287455f8f..3f8e9645248d 100644
--- a/drivers/hwmon/nct7363.c
+++ b/drivers/hwmon/nct7363.c
@@ -45,8 +45,8 @@ static inline unsigned int fan_from_reg(u16 val)
 }
 
 static const struct of_device_id nct7363_of_match[] = {
-	{ .compatible = "nuvoton,nct7363", },
-	{ .compatible = "nuvoton,nct7362", },
+	{ .compatible = "nuvoton,nct7363" },
+	{ .compatible = "nuvoton,nct7362" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, nct7363_of_match);
diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-fan.c
index db5494f66412..81b0dccc073d 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -1139,9 +1139,14 @@ static int npcm7xx_pwm_fan_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id of_pwm_fan_match_table[] = {
-	{ .compatible = "nuvoton,npcm750-pwm-fan", .data = &npcm7xx_hwmon_info},
-	{ .compatible = "nuvoton,npcm845-pwm-fan", .data = &npcm8xx_hwmon_info},
-	{},
+	{
+		.compatible = "nuvoton,npcm750-pwm-fan",
+		.data = &npcm7xx_hwmon_info,
+	}, {
+		.compatible = "nuvoton,npcm845-pwm-fan",
+		.data = &npcm8xx_hwmon_info,
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, of_pwm_fan_match_table);
 
diff --git a/drivers/hwmon/nsa320-hwmon.c b/drivers/hwmon/nsa320-hwmon.c
index fd67900a1769..445f90a9483e 100644
--- a/drivers/hwmon/nsa320-hwmon.c
+++ b/drivers/hwmon/nsa320-hwmon.c
@@ -151,8 +151,8 @@ static struct attribute *nsa320_attrs[] = {
 ATTRIBUTE_GROUPS(nsa320);
 
 static const struct of_device_id of_nsa320_hwmon_match[] = {
-	{ .compatible = "zyxel,nsa320-mcu", },
-	{ },
+	{ .compatible = "zyxel,nsa320-mcu" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, of_nsa320_hwmon_match);
 
diff --git a/drivers/hwmon/ntc_thermistor.c b/drivers/hwmon/ntc_thermistor.c
index 3ed5048e3dee..d37581dd3aa9 100644
--- a/drivers/hwmon/ntc_thermistor.c
+++ b/drivers/hwmon/ntc_thermistor.c
@@ -695,41 +695,59 @@ static int ntc_thermistor_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id ntc_match[] = {
-	{ .compatible = "epcos,b57330v2103",
-		.data = &ntc_thermistor_id[NTC_B57330V2103]},
-	{ .compatible = "epcos,b57891s0103",
-		.data = &ntc_thermistor_id[NTC_B57891S0103] },
-	{ .compatible = "murata,ncp03wb473",
-		.data = &ntc_thermistor_id[NTC_NCP03WB473] },
-	{ .compatible = "murata,ncp03wf104",
-		.data = &ntc_thermistor_id[NTC_NCP03WF104] },
-	{ .compatible = "murata,ncp15wb473",
-		.data = &ntc_thermistor_id[NTC_NCP15WB473] },
-	{ .compatible = "murata,ncp15wl333",
-		.data = &ntc_thermistor_id[NTC_NCP15WL333] },
-	{ .compatible = "murata,ncp15xh103",
-		.data = &ntc_thermistor_id[NTC_NCP15XH103] },
-	{ .compatible = "murata,ncp18wb473",
-		.data = &ntc_thermistor_id[NTC_NCP18WB473] },
-	{ .compatible = "murata,ncp21wb473",
-		.data = &ntc_thermistor_id[NTC_NCP21WB473] },
-	{ .compatible = "samsung,1404-001221",
-		.data = &ntc_thermistor_id[NTC_SSG1404001221] },
-	{ .compatible = "murata,ncp18wm474",
-		.data = &ntc_thermistor_id[NTC_NCP18WM474] },
+	{
+		.compatible = "epcos,b57330v2103",
+		.data = &ntc_thermistor_id[NTC_B57330V2103],
+	}, {
+		.compatible = "epcos,b57891s0103",
+		.data = &ntc_thermistor_id[NTC_B57891S0103],
+	}, {
+		.compatible = "murata,ncp03wb473",
+		.data = &ntc_thermistor_id[NTC_NCP03WB473],
+	}, {
+		.compatible = "murata,ncp03wf104",
+		.data = &ntc_thermistor_id[NTC_NCP03WF104],
+	}, {
+		.compatible = "murata,ncp15wb473",
+		.data = &ntc_thermistor_id[NTC_NCP15WB473],
+	}, {
+		.compatible = "murata,ncp15wl333",
+		.data = &ntc_thermistor_id[NTC_NCP15WL333],
+	}, {
+		.compatible = "murata,ncp15xh103",
+		.data = &ntc_thermistor_id[NTC_NCP15XH103],
+	}, {
+		.compatible = "murata,ncp18wb473",
+		.data = &ntc_thermistor_id[NTC_NCP18WB473],
+	}, {
+		.compatible = "murata,ncp21wb473",
+		.data = &ntc_thermistor_id[NTC_NCP21WB473],
+	}, {
+		.compatible = "samsung,1404-001221",
+		.data = &ntc_thermistor_id[NTC_SSG1404001221],
+	}, {
+		.compatible = "murata,ncp18wm474",
+		.data = &ntc_thermistor_id[NTC_NCP18WM474],
+	},
 
 	/* Usage of vendor name "ntc" is deprecated */
-	{ .compatible = "ntc,ncp03wb473",
-		.data = &ntc_thermistor_id[NTC_NCP03WB473] },
-	{ .compatible = "ntc,ncp15wb473",
-		.data = &ntc_thermistor_id[NTC_NCP15WB473] },
-	{ .compatible = "ntc,ncp15wl333",
-		.data = &ntc_thermistor_id[NTC_NCP15WL333] },
-	{ .compatible = "ntc,ncp18wb473",
-		.data = &ntc_thermistor_id[NTC_NCP18WB473] },
-	{ .compatible = "ntc,ncp21wb473",
-		.data = &ntc_thermistor_id[NTC_NCP21WB473] },
-	{ },
+	{
+		.compatible = "ntc,ncp03wb473",
+		.data = &ntc_thermistor_id[NTC_NCP03WB473],
+	}, {
+		.compatible = "ntc,ncp15wb473",
+		.data = &ntc_thermistor_id[NTC_NCP15WB473],
+	}, {
+		.compatible = "ntc,ncp15wl333",
+		.data = &ntc_thermistor_id[NTC_NCP15WL333],
+	}, {
+		.compatible = "ntc,ncp18wb473",
+		.data = &ntc_thermistor_id[NTC_NCP18WB473],
+	}, {
+		.compatible = "ntc,ncp21wb473",
+		.data = &ntc_thermistor_id[NTC_NCP21WB473],
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ntc_match);
 
diff --git a/drivers/hwmon/nzxt-kraken2.c b/drivers/hwmon/nzxt-kraken2.c
index 6f98947409b8..44958d3f96fb 100644
--- a/drivers/hwmon/nzxt-kraken2.c
+++ b/drivers/hwmon/nzxt-kraken2.c
@@ -212,7 +212,6 @@ static const struct hid_device_id kraken2_table[] = {
 	{ HID_USB_DEVICE(0x1e71, 0x170e) }, /* NZXT Kraken X42/X52/X62/X72 */
 	{ }
 };
-
 MODULE_DEVICE_TABLE(hid, kraken2_table);
 
 static struct hid_driver kraken2_driver = {
diff --git a/drivers/hwmon/nzxt-kraken3.c b/drivers/hwmon/nzxt-kraken3.c
index f926e5177af1..04bedf16871d 100644
--- a/drivers/hwmon/nzxt-kraken3.c
+++ b/drivers/hwmon/nzxt-kraken3.c
@@ -1037,7 +1037,6 @@ static const struct hid_device_id kraken3_table[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_NZXT, USB_PRODUCT_ID_KRAKEN2024_ELITE) },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(hid, kraken3_table);
 
 static struct hid_driver kraken3_driver = {
diff --git a/drivers/hwmon/nzxt-smart2.c b/drivers/hwmon/nzxt-smart2.c
index 6ddb0e4a32a6..df335da18c76 100644
--- a/drivers/hwmon/nzxt-smart2.c
+++ b/drivers/hwmon/nzxt-smart2.c
@@ -822,8 +822,9 @@ static const struct hid_device_id nzxt_smart2_hid_id_table[] = {
 	{ HID_USB_DEVICE(0x1e71, 0x2011) }, /* NZXT RGB & Fan Controller (6 RGB) */
 	{ HID_USB_DEVICE(0x1e71, 0x2019) }, /* NZXT RGB & Fan Controller (6 RGB) */
 	{ HID_USB_DEVICE(0x1e71, 0x2020) }, /* NZXT RGB & Fan Controller (6 RGB) */
-	{},
+	{ }
 };
+MODULE_DEVICE_TABLE(hid, nzxt_smart2_hid_id_table);
 
 static struct hid_driver nzxt_smart2_hid_driver = {
 	.name = "nzxt-smart2",
@@ -843,8 +844,6 @@ static void __exit nzxt_smart2_exit(void)
 {
 	hid_unregister_driver(&nzxt_smart2_hid_driver);
 }
-
-MODULE_DEVICE_TABLE(hid, nzxt_smart2_hid_id_table);
 MODULE_AUTHOR("Aleksandr Mezin <mezin.alexander@gmail.com>");
 MODULE_DESCRIPTION("Driver for NZXT RGB & Fan Controller/Smart Device V2");
 MODULE_LICENSE("GPL");
diff --git a/drivers/hwmon/occ/p8_i2c.c b/drivers/hwmon/occ/p8_i2c.c
index b4c8e2ea3759..35f6904c8d5b 100644
--- a/drivers/hwmon/occ/p8_i2c.c
+++ b/drivers/hwmon/occ/p8_i2c.c
@@ -235,7 +235,7 @@ static void p8_i2c_occ_remove(struct i2c_client *client)
 
 static const struct of_device_id p8_i2c_occ_of_match[] = {
 	{ .compatible = "ibm,p8-occ-hwmon" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, p8_i2c_occ_of_match);
 
diff --git a/drivers/hwmon/occ/p9_sbe.c b/drivers/hwmon/occ/p9_sbe.c
index 5a4190300046..a180c55e48d9 100644
--- a/drivers/hwmon/occ/p9_sbe.c
+++ b/drivers/hwmon/occ/p9_sbe.c
@@ -181,7 +181,7 @@ static void p9_sbe_occ_remove(struct platform_device *pdev)
 static const struct of_device_id p9_sbe_occ_of_match[] = {
 	{ .compatible = "ibm,p9-occ-hwmon" },
 	{ .compatible = "ibm,p10-occ-hwmon" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, p9_sbe_occ_of_match);
 
diff --git a/drivers/hwmon/pmbus/acbel-fsg032.c b/drivers/hwmon/pmbus/acbel-fsg032.c
index d36076b9c44d..e433080f79cd 100644
--- a/drivers/hwmon/pmbus/acbel-fsg032.c
+++ b/drivers/hwmon/pmbus/acbel-fsg032.c
@@ -105,7 +105,7 @@ static int acbel_fsg032_probe(struct i2c_client *client)
 
 static const struct of_device_id acbel_fsg032_of_match[] = {
 	{ .compatible = "acbel,fsg032" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, acbel_fsg032_of_match);
 
diff --git a/drivers/hwmon/pmbus/adm1275.c b/drivers/hwmon/pmbus/adm1275.c
index a558e222a9df..953496063987 100644
--- a/drivers/hwmon/pmbus/adm1275.c
+++ b/drivers/hwmon/pmbus/adm1275.c
@@ -504,18 +504,43 @@ static int adm1275_read_byte_data(struct i2c_client *client, int page, int reg)
 }
 
 static const struct i2c_device_id adm1275_id[] = {
-	{ .name = "adm1075", .driver_data = adm1075 },
-	{ .name = "adm1272", .driver_data = adm1272 },
-	{ .name = "adm1273", .driver_data = adm1273 },
-	{ .name = "adm1275", .driver_data = adm1275 },
-	{ .name = "adm1276", .driver_data = adm1276 },
-	{ .name = "adm1278", .driver_data = adm1278 },
-	{ .name = "adm1281", .driver_data = adm1281 },
-	{ .name = "adm1293", .driver_data = adm1293 },
-	{ .name = "adm1294", .driver_data = adm1294 },
-	{ .name = "bd12780", .driver_data = bd12780 },
-	{ .name = "bd12790", .driver_data = bd12790 },
-	{ .name = "mc09c", .driver_data = sq24905c },
+	{
+		.name = "adm1075",
+		.driver_data = adm1075,
+	}, {
+		.name = "adm1272",
+		.driver_data = adm1272,
+	}, {
+		.name = "adm1273",
+		.driver_data = adm1273,
+	}, {
+		.name = "adm1275",
+		.driver_data = adm1275,
+	}, {
+		.name = "adm1276",
+		.driver_data = adm1276,
+	}, {
+		.name = "adm1278",
+		.driver_data = adm1278,
+	}, {
+		.name = "adm1281",
+		.driver_data = adm1281,
+	}, {
+		.name = "adm1293",
+		.driver_data = adm1293,
+	}, {
+		.name = "adm1294",
+		.driver_data = adm1294,
+	}, {
+		.name = "bd12780",
+		.driver_data = bd12780,
+	}, {
+		.name = "bd12790",
+		.driver_data = bd12790,
+	}, {
+		.name = "mc09c",
+		.driver_data = sq24905c,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, adm1275_id);
@@ -975,18 +1000,18 @@ static int adm1275_probe(struct i2c_client *client)
 }
 
 static const struct of_device_id adm1275_of_match[] = {
-	{ .compatible = "adi,adm1075", },
-	{ .compatible = "adi,adm1272", },
-	{ .compatible = "adi,adm1273", },
-	{ .compatible = "adi,adm1275", },
-	{ .compatible = "adi,adm1276", },
-	{ .compatible = "adi,adm1278", },
-	{ .compatible = "adi,adm1281", },
-	{ .compatible = "adi,adm1293", },
-	{ .compatible = "adi,adm1294", },
-	{ .compatible = "rohm,bd12780", },
-	{ .compatible = "rohm,bd12790", },
-	{ .compatible = "silergy,mc09c", },
+	{ .compatible = "adi,adm1075" },
+	{ .compatible = "adi,adm1272" },
+	{ .compatible = "adi,adm1273" },
+	{ .compatible = "adi,adm1275" },
+	{ .compatible = "adi,adm1276" },
+	{ .compatible = "adi,adm1278" },
+	{ .compatible = "adi,adm1281" },
+	{ .compatible = "adi,adm1293" },
+	{ .compatible = "adi,adm1294" },
+	{ .compatible = "rohm,bd12780" },
+	{ .compatible = "rohm,bd12790" },
+	{ .compatible = "silergy,mc09c" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, adm1275_of_match);
diff --git a/drivers/hwmon/pmbus/adp1050.c b/drivers/hwmon/pmbus/adp1050.c
index c3ad33024df9..71b78e0732d1 100644
--- a/drivers/hwmon/pmbus/adp1050.c
+++ b/drivers/hwmon/pmbus/adp1050.c
@@ -88,20 +88,38 @@ static int adp1050_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id adp1050_id[] = {
-	{ .name = "adp1050", .driver_data = (kernel_ulong_t)&adp1050_info },
-	{ .name = "adp1051", .driver_data = (kernel_ulong_t)&adp1051_info },
-	{ .name = "adp1055", .driver_data = (kernel_ulong_t)&adp1055_info },
-	{ .name = "ltp8800", .driver_data = (kernel_ulong_t)&ltp8800_info },
-	{}
+	{
+		.name = "adp1050",
+		.driver_data = (kernel_ulong_t)&adp1050_info,
+	}, {
+		.name = "adp1051",
+		.driver_data = (kernel_ulong_t)&adp1051_info,
+	}, {
+		.name = "adp1055",
+		.driver_data = (kernel_ulong_t)&adp1055_info,
+	}, {
+		.name = "ltp8800",
+		.driver_data = (kernel_ulong_t)&ltp8800_info,
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(i2c, adp1050_id);
 
 static const struct of_device_id adp1050_of_match[] = {
-	{ .compatible = "adi,adp1050", .data = &adp1050_info },
-	{ .compatible = "adi,adp1051", .data = &adp1051_info },
-	{ .compatible = "adi,adp1055", .data = &adp1055_info },
-	{ .compatible = "adi,ltp8800", .data = &ltp8800_info },
-	{}
+	{
+		.compatible = "adi,adp1050",
+		.data = &adp1050_info,
+	}, {
+		.compatible = "adi,adp1051",
+		.data = &adp1051_info,
+	}, {
+		.compatible = "adi,adp1055",
+		.data = &adp1055_info,
+	}, {
+		.compatible = "adi,ltp8800",
+		.data = &ltp8800_info,
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, adp1050_of_match);
 
diff --git a/drivers/hwmon/pmbus/aps-379.c b/drivers/hwmon/pmbus/aps-379.c
index 237ce3cbcc9c..cafd1d3cc692 100644
--- a/drivers/hwmon/pmbus/aps-379.c
+++ b/drivers/hwmon/pmbus/aps-379.c
@@ -135,7 +135,7 @@ static int aps_379_probe(struct i2c_client *client)
 
 static const struct of_device_id aps_379_of_match[] = {
 	{ .compatible = "sony,aps-379" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, aps_379_of_match);
 
diff --git a/drivers/hwmon/pmbus/bel-pfe.c b/drivers/hwmon/pmbus/bel-pfe.c
index 9e3dc9d29c56..dd5ede051e97 100644
--- a/drivers/hwmon/pmbus/bel-pfe.c
+++ b/drivers/hwmon/pmbus/bel-pfe.c
@@ -106,11 +106,15 @@ static int pfe_pmbus_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id pfe_device_id[] = {
-	{ .name = "pfe1100", .driver_data = pfe1100 },
-	{ .name = "pfe3000", .driver_data = pfe3000 },
+	{
+		.name = "pfe1100",
+		.driver_data = pfe1100,
+	}, {
+		.name = "pfe3000",
+		.driver_data = pfe3000,
+	},
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, pfe_device_id);
 
 static struct i2c_driver pfe_pmbus_driver = {
diff --git a/drivers/hwmon/pmbus/bpa-rs600.c b/drivers/hwmon/pmbus/bpa-rs600.c
index aa375fea61ea..fb2cd1d67333 100644
--- a/drivers/hwmon/pmbus/bpa-rs600.c
+++ b/drivers/hwmon/pmbus/bpa-rs600.c
@@ -147,8 +147,13 @@ static struct pmbus_driver_info bpa_rs600_info = {
 };
 
 static const struct i2c_device_id bpa_rs600_id[] = {
-	{ .name = "bpa-rs600", .driver_data = bpa_rs600 },
-	{ .name = "bpd-rs600", .driver_data = bpd_rs600 },
+	{
+		.name = "bpa-rs600",
+		.driver_data = bpa_rs600,
+	}, {
+		.name = "bpd-rs600",
+		.driver_data = bpd_rs600,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, bpa_rs600_id);
@@ -188,7 +193,7 @@ static int bpa_rs600_probe(struct i2c_client *client)
 
 static const struct of_device_id bpa_rs600_of_match[] = {
 	{ .compatible = "blutek,bpa-rs600" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, bpa_rs600_of_match);
 
diff --git a/drivers/hwmon/pmbus/crps.c b/drivers/hwmon/pmbus/crps.c
index 2be3869ae8c8..735b0bedd028 100644
--- a/drivers/hwmon/pmbus/crps.c
+++ b/drivers/hwmon/pmbus/crps.c
@@ -54,7 +54,7 @@ static const struct of_device_id crps_of_match[] = {
 	{
 		.compatible = "intel,crps185",
 	},
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, crps_of_match);
 
diff --git a/drivers/hwmon/pmbus/d1u74t.c b/drivers/hwmon/pmbus/d1u74t.c
index a15a4d684743..d92d04c5918e 100644
--- a/drivers/hwmon/pmbus/d1u74t.c
+++ b/drivers/hwmon/pmbus/d1u74t.c
@@ -13,7 +13,7 @@
 
 static const struct i2c_device_id d1u74t_id[] = {
 	{ .name = "d1u74t" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(i2c, d1u74t_id);
 
@@ -69,7 +69,7 @@ static const struct of_device_id d1u74t_of_match[] = {
 	{
 		.compatible = "murata,d1u74t",
 	},
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, d1u74t_of_match);
 
diff --git a/drivers/hwmon/pmbus/dps920ab.c b/drivers/hwmon/pmbus/dps920ab.c
index 6f503f59c2b3..1a32f328803f 100644
--- a/drivers/hwmon/pmbus/dps920ab.c
+++ b/drivers/hwmon/pmbus/dps920ab.c
@@ -186,10 +186,9 @@ static int dps920ab_probe(struct i2c_client *client)
 }
 
 static const struct of_device_id dps920ab_of_match[] = {
-	{ .compatible = "delta,dps920ab", },
-	{}
+	{ .compatible = "delta,dps920ab" },
+	{ }
 };
-
 MODULE_DEVICE_TABLE(of, dps920ab_of_match);
 
 static const struct i2c_device_id dps920ab_device_id[] = {
diff --git a/drivers/hwmon/pmbus/e50sn12051.c b/drivers/hwmon/pmbus/e50sn12051.c
index cfbbf021bb1c..4730a63ca0bb 100644
--- a/drivers/hwmon/pmbus/e50sn12051.c
+++ b/drivers/hwmon/pmbus/e50sn12051.c
@@ -27,7 +27,7 @@ MODULE_DEVICE_TABLE(i2c, e50sn12051_id);
 
 static const struct of_device_id e50sn12051_of_match[] = {
 	{ .compatible = "delta,e50sn12051" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, e50sn12051_of_match);
 
diff --git a/drivers/hwmon/pmbus/fs1412.c b/drivers/hwmon/pmbus/fs1412.c
index de69116c43f5..3b03fc3e8c97 100644
--- a/drivers/hwmon/pmbus/fs1412.c
+++ b/drivers/hwmon/pmbus/fs1412.c
@@ -101,8 +101,13 @@ static struct pmbus_driver_info fs1412_info[] = {
 };
 
 static const struct i2c_device_id fs1412_id[] = {
-	{ .name = "fs1412", .driver_data = fs1412 },
-	{ .name = "fs1525", .driver_data = fs1525 },
+	{
+		.name = "fs1412",
+		.driver_data = fs1412,
+	}, {
+		.name = "fs1525",
+		.driver_data = fs1525,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, fs1412_id);
@@ -148,8 +153,13 @@ static int fs1412_probe(struct i2c_client *client)
 }
 
 static const struct of_device_id fs1412_of_match[] = {
-	{ .compatible = "tdk,fs1412", .data = (void *)fs1412 },
-	{ .compatible = "tdk,fs1525", .data = (void *)fs1525 },
+	{
+		.compatible = "tdk,fs1412",
+		.data = (void *)fs1412,
+	}, {
+		.compatible = "tdk,fs1525",
+		.data = (void *)fs1525,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(of, fs1412_of_match);
diff --git a/drivers/hwmon/pmbus/fsp-3y.c b/drivers/hwmon/pmbus/fsp-3y.c
index acce713a1ca3..fd16f1aa8d51 100644
--- a/drivers/hwmon/pmbus/fsp-3y.c
+++ b/drivers/hwmon/pmbus/fsp-3y.c
@@ -272,8 +272,13 @@ static int fsp3y_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id fsp3y_id[] = {
-	{ .name = "ym2151e", .driver_data = ym2151e },
-	{ .name = "yh5151e", .driver_data = yh5151e },
+	{
+		.name = "ym2151e",
+		.driver_data = ym2151e,
+	}, {
+		.name = "yh5151e",
+		.driver_data = yh5151e,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, fsp3y_id);
diff --git a/drivers/hwmon/pmbus/hac300s.c b/drivers/hwmon/pmbus/hac300s.c
index 9172928e37b9..be4cc059ee15 100644
--- a/drivers/hwmon/pmbus/hac300s.c
+++ b/drivers/hwmon/pmbus/hac300s.c
@@ -107,7 +107,7 @@ static int hac300s_probe(struct i2c_client *client)
 
 static const struct of_device_id hac300s_of_match[] = {
 	{ .compatible = "hitron,hac300s" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, hac300s_of_match);
 
diff --git a/drivers/hwmon/pmbus/ibm-cffps.c b/drivers/hwmon/pmbus/ibm-cffps.c
index 29f1f09757dd..c7c0ae4eb8e1 100644
--- a/drivers/hwmon/pmbus/ibm-cffps.c
+++ b/drivers/hwmon/pmbus/ibm-cffps.c
@@ -472,9 +472,16 @@ static struct pmbus_platform_data ibm_cffps_pdata = {
 };
 
 static const struct i2c_device_id ibm_cffps_id[] = {
-	{ .name = "ibm_cffps1", .driver_data = cffps1 },
-	{ .name = "ibm_cffps2", .driver_data = cffps2 },
-	{ .name = "ibm_cffps", .driver_data = cffps_unknown },
+	{
+		.name = "ibm_cffps1",
+		.driver_data = cffps1,
+	}, {
+		.name = "ibm_cffps2",
+		.driver_data = cffps2,
+	}, {
+		.name = "ibm_cffps",
+		.driver_data = cffps_unknown,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, ibm_cffps_id);
@@ -577,17 +584,17 @@ static int ibm_cffps_probe(struct i2c_client *client)
 static const struct of_device_id ibm_cffps_of_match[] = {
 	{
 		.compatible = "ibm,cffps1",
-		.data = (void *)cffps1
+		.data = (void *)cffps1,
 	},
 	{
 		.compatible = "ibm,cffps2",
-		.data = (void *)cffps2
+		.data = (void *)cffps2,
 	},
 	{
 		.compatible = "ibm,cffps",
-		.data = (void *)cffps_unknown
+		.data = (void *)cffps_unknown,
 	},
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ibm_cffps_of_match);
 
diff --git a/drivers/hwmon/pmbus/ina233.c b/drivers/hwmon/pmbus/ina233.c
index 65b7c57089a1..1b6e2d7a8113 100644
--- a/drivers/hwmon/pmbus/ina233.c
+++ b/drivers/hwmon/pmbus/ina233.c
@@ -174,7 +174,7 @@ MODULE_DEVICE_TABLE(i2c, ina233_id);
 
 static const struct of_device_id ina233_of_match[] = {
 	{ .compatible = "ti,ina233" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ina233_of_match);
 
diff --git a/drivers/hwmon/pmbus/inspur-ipsps.c b/drivers/hwmon/pmbus/inspur-ipsps.c
index 01ff392c71d8..4d7f887cd545 100644
--- a/drivers/hwmon/pmbus/inspur-ipsps.c
+++ b/drivers/hwmon/pmbus/inspur-ipsps.c
@@ -205,7 +205,7 @@ MODULE_DEVICE_TABLE(i2c, ipsps_id);
 #ifdef CONFIG_OF
 static const struct of_device_id ipsps_of_match[] = {
 	{ .compatible = "inspur,ipsps1" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ipsps_of_match);
 #endif
diff --git a/drivers/hwmon/pmbus/ir35221.c b/drivers/hwmon/pmbus/ir35221.c
index 54357d03099b..08e5a6d11920 100644
--- a/drivers/hwmon/pmbus/ir35221.c
+++ b/drivers/hwmon/pmbus/ir35221.c
@@ -130,7 +130,6 @@ static const struct i2c_device_id ir35221_id[] = {
 	{ .name = "ir35221" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, ir35221_id);
 
 static struct i2c_driver ir35221_driver = {
diff --git a/drivers/hwmon/pmbus/ir36021.c b/drivers/hwmon/pmbus/ir36021.c
index e0d16aad5ee0..486339af350b 100644
--- a/drivers/hwmon/pmbus/ir36021.c
+++ b/drivers/hwmon/pmbus/ir36021.c
@@ -50,7 +50,7 @@ MODULE_DEVICE_TABLE(i2c, ir36021_id);
 
 static const struct of_device_id ir36021_of_id[] = {
 	{ .compatible = "infineon,ir36021" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ir36021_of_id);
 
diff --git a/drivers/hwmon/pmbus/ir38064.c b/drivers/hwmon/pmbus/ir38064.c
index 83ea4b258372..5bac56d6b283 100644
--- a/drivers/hwmon/pmbus/ir38064.c
+++ b/drivers/hwmon/pmbus/ir38064.c
@@ -59,7 +59,6 @@ static const struct i2c_device_id ir38064_id[] = {
 	{ .name = "ir38263" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, ir38064_id);
 
 static const struct of_device_id ir38064_of_match[] = {
@@ -67,7 +66,7 @@ static const struct of_device_id ir38064_of_match[] = {
 	{ .compatible = "infineon,ir38064" },
 	{ .compatible = "infineon,ir38164" },
 	{ .compatible = "infineon,ir38263" },
-	{}
+	{ }
 };
 
 MODULE_DEVICE_TABLE(of, ir38064_of_match);
diff --git a/drivers/hwmon/pmbus/irps5401.c b/drivers/hwmon/pmbus/irps5401.c
index 1694b96d7abf..2acbcf1805b9 100644
--- a/drivers/hwmon/pmbus/irps5401.c
+++ b/drivers/hwmon/pmbus/irps5401.c
@@ -47,7 +47,6 @@ static const struct i2c_device_id irps5401_id[] = {
 	{ .name = "irps5401" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, irps5401_id);
 
 static struct i2c_driver irps5401_driver = {
diff --git a/drivers/hwmon/pmbus/isl68137.c b/drivers/hwmon/pmbus/isl68137.c
index 3b615bffd7b7..57f91cda70d5 100644
--- a/drivers/hwmon/pmbus/isl68137.c
+++ b/drivers/hwmon/pmbus/isl68137.c
@@ -409,108 +409,295 @@ static int isl68137_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id raa_dmpvr_id[] = {
-	{ .name = "isl68137", .driver_data = raa_dmpvr1_2rail },
-	{ .name = "isl68220", .driver_data = raa_dmpvr2_2rail },
-	{ .name = "isl68221", .driver_data = raa_dmpvr2_3rail },
-	{ .name = "isl68222", .driver_data = raa_dmpvr2_2rail },
-	{ .name = "isl68223", .driver_data = raa_dmpvr2_2rail },
-	{ .name = "isl68224", .driver_data = raa_dmpvr2_3rail },
-	{ .name = "isl68225", .driver_data = raa_dmpvr2_2rail },
-	{ .name = "isl68226", .driver_data = raa_dmpvr2_3rail },
-	{ .name = "isl68227", .driver_data = raa_dmpvr2_1rail },
-	{ .name = "isl68229", .driver_data = raa_dmpvr2_3rail },
-	{ .name = "isl68233", .driver_data = raa_dmpvr2_2rail },
-	{ .name = "isl68239", .driver_data = raa_dmpvr2_3rail },
+	{
+		.name = "isl68137",
+		.driver_data = raa_dmpvr1_2rail,
+	}, {
+		.name = "isl68220",
+		.driver_data = raa_dmpvr2_2rail,
+	}, {
+		.name = "isl68221",
+		.driver_data = raa_dmpvr2_3rail,
+	}, {
+		.name = "isl68222",
+		.driver_data = raa_dmpvr2_2rail,
+	}, {
+		.name = "isl68223",
+		.driver_data = raa_dmpvr2_2rail,
+	}, {
+		.name = "isl68224",
+		.driver_data = raa_dmpvr2_3rail,
+	}, {
+		.name = "isl68225",
+		.driver_data = raa_dmpvr2_2rail,
+	}, {
+		.name = "isl68226",
+		.driver_data = raa_dmpvr2_3rail,
+	}, {
+		.name = "isl68227",
+		.driver_data = raa_dmpvr2_1rail,
+	}, {
+		.name = "isl68229",
+		.driver_data = raa_dmpvr2_3rail,
+	}, {
+		.name = "isl68233",
+		.driver_data = raa_dmpvr2_2rail,
+	}, {
+		.name = "isl68239",
+		.driver_data = raa_dmpvr2_3rail,
+	},
 
-	{ .name = "isl69222", .driver_data = raa_dmpvr2_2rail },
-	{ .name = "isl69223", .driver_data = raa_dmpvr2_3rail },
-	{ .name = "isl69224", .driver_data = raa_dmpvr2_2rail },
-	{ .name = "isl69225", .driver_data = raa_dmpvr2_2rail },
-	{ .name = "isl69227", .driver_data = raa_dmpvr2_3rail },
-	{ .name = "isl69228", .driver_data = raa_dmpvr2_3rail },
-	{ .name = "isl69234", .driver_data = raa_dmpvr2_2rail },
-	{ .name = "isl69236", .driver_data = raa_dmpvr2_2rail },
-	{ .name = "isl69239", .driver_data = raa_dmpvr2_3rail },
-	{ .name = "isl69242", .driver_data = raa_dmpvr2_2rail },
-	{ .name = "isl69243", .driver_data = raa_dmpvr2_1rail },
-	{ .name = "isl69247", .driver_data = raa_dmpvr2_2rail },
-	{ .name = "isl69248", .driver_data = raa_dmpvr2_2rail },
-	{ .name = "isl69254", .driver_data = raa_dmpvr2_2rail },
-	{ .name = "isl69255", .driver_data = raa_dmpvr2_2rail },
-	{ .name = "isl69256", .driver_data = raa_dmpvr2_2rail },
-	{ .name = "isl69259", .driver_data = raa_dmpvr2_2rail },
-	{ .name = "isl69260", .driver_data = raa_dmpvr2_2rail },
-	{ .name = "isl69268", .driver_data = raa_dmpvr2_2rail },
-	{ .name = "isl69269", .driver_data = raa_dmpvr2_3rail },
-	{ .name = "isl69298", .driver_data = raa_dmpvr2_2rail },
+	{
+		.name = "isl69222",
+		.driver_data = raa_dmpvr2_2rail,
+	}, {
+		.name = "isl69223",
+		.driver_data = raa_dmpvr2_3rail,
+	}, {
+		.name = "isl69224",
+		.driver_data = raa_dmpvr2_2rail,
+	}, {
+		.name = "isl69225",
+		.driver_data = raa_dmpvr2_2rail,
+	}, {
+		.name = "isl69227",
+		.driver_data = raa_dmpvr2_3rail,
+	}, {
+		.name = "isl69228",
+		.driver_data = raa_dmpvr2_3rail,
+	}, {
+		.name = "isl69234",
+		.driver_data = raa_dmpvr2_2rail,
+	}, {
+		.name = "isl69236",
+		.driver_data = raa_dmpvr2_2rail,
+	}, {
+		.name = "isl69239",
+		.driver_data = raa_dmpvr2_3rail,
+	}, {
+		.name = "isl69242",
+		.driver_data = raa_dmpvr2_2rail,
+	}, {
+		.name = "isl69243",
+		.driver_data = raa_dmpvr2_1rail,
+	}, {
+		.name = "isl69247",
+		.driver_data = raa_dmpvr2_2rail,
+	}, {
+		.name = "isl69248",
+		.driver_data = raa_dmpvr2_2rail,
+	}, {
+		.name = "isl69254",
+		.driver_data = raa_dmpvr2_2rail,
+	}, {
+		.name = "isl69255",
+		.driver_data = raa_dmpvr2_2rail,
+	}, {
+		.name = "isl69256",
+		.driver_data = raa_dmpvr2_2rail,
+	}, {
+		.name = "isl69259",
+		.driver_data = raa_dmpvr2_2rail,
+	}, {
+		.name = "isl69260",
+		.driver_data = raa_dmpvr2_2rail,
+	}, {
+		.name = "isl69268",
+		.driver_data = raa_dmpvr2_2rail,
+	}, {
+		.name = "isl69269",
+		.driver_data = raa_dmpvr2_3rail,
+	}, {
+		.name = "isl69298",
+		.driver_data = raa_dmpvr2_2rail,
+	},
 
-	{ .name = "raa228000", .driver_data = raa_dmpvr2_hv },
-	{ .name = "raa228004", .driver_data = raa_dmpvr2_hv },
-	{ .name = "raa228006", .driver_data = raa_dmpvr2_hv },
-	{ .name = "raa228228", .driver_data = raa_dmpvr2_2rail_nontc },
-	{ .name = "raa228244", .driver_data = raa_dmpvr2_2rail_nontc },
-	{ .name = "raa228246", .driver_data = raa_dmpvr2_2rail_nontc },
-	{ .name = "raa228942", .driver_data = raa_dmpvr2_2rail_nontc },
-	{ .name = "raa228943", .driver_data = raa_dmpvr2_2rail_nontc },
-	{ .name = "raa229001", .driver_data = raa_dmpvr2_2rail },
-	{ .name = "raa229004", .driver_data = raa_dmpvr2_2rail },
-	{ .name = "raa229141", .driver_data = raa_dmpvr2_2rail_pmbus },
-	{ .name = "raa229621", .driver_data = raa_dmpvr2_2rail },
-	{ .name = "raa229639", .driver_data = raa_dmpvr2_2rail_nontc },
-	{ .name = "raa229640", .driver_data = raa_dmpvr2_2rail_nontc },
+	{
+		.name = "raa228000",
+		.driver_data = raa_dmpvr2_hv,
+	}, {
+		.name = "raa228004",
+		.driver_data = raa_dmpvr2_hv,
+	}, {
+		.name = "raa228006",
+		.driver_data = raa_dmpvr2_hv,
+	}, {
+		.name = "raa228228",
+		.driver_data = raa_dmpvr2_2rail_nontc,
+	}, {
+		.name = "raa228244",
+		.driver_data = raa_dmpvr2_2rail_nontc,
+	}, {
+		.name = "raa228246",
+		.driver_data = raa_dmpvr2_2rail_nontc,
+	}, {
+		.name = "raa228942",
+		.driver_data = raa_dmpvr2_2rail_nontc,
+	}, {
+		.name = "raa228943",
+		.driver_data = raa_dmpvr2_2rail_nontc,
+	}, {
+		.name = "raa229001",
+		.driver_data = raa_dmpvr2_2rail,
+	}, {
+		.name = "raa229004",
+		.driver_data = raa_dmpvr2_2rail,
+	}, {
+		.name = "raa229141",
+		.driver_data = raa_dmpvr2_2rail_pmbus,
+	}, {
+		.name = "raa229621",
+		.driver_data = raa_dmpvr2_2rail,
+	}, {
+		.name = "raa229639",
+		.driver_data = raa_dmpvr2_2rail_nontc,
+	}, {
+		.name = "raa229640",
+		.driver_data = raa_dmpvr2_2rail_nontc,
+	},
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, raa_dmpvr_id);
 
 static const struct of_device_id isl68137_of_match[] = {
-	{ .compatible = "isil,isl68137", .data = (void *)raa_dmpvr1_2rail },
-	{ .compatible = "renesas,isl68220", .data = (void *)raa_dmpvr2_2rail },
-	{ .compatible = "renesas,isl68221", .data = (void *)raa_dmpvr2_3rail },
-	{ .compatible = "renesas,isl68222", .data = (void *)raa_dmpvr2_2rail },
-	{ .compatible = "renesas,isl68223", .data = (void *)raa_dmpvr2_2rail },
-	{ .compatible = "renesas,isl68224", .data = (void *)raa_dmpvr2_3rail },
-	{ .compatible = "renesas,isl68225", .data = (void *)raa_dmpvr2_2rail },
-	{ .compatible = "renesas,isl68226", .data = (void *)raa_dmpvr2_3rail },
-	{ .compatible = "renesas,isl68227", .data = (void *)raa_dmpvr2_1rail },
-	{ .compatible = "renesas,isl68229", .data = (void *)raa_dmpvr2_3rail },
-	{ .compatible = "renesas,isl68233", .data = (void *)raa_dmpvr2_2rail },
-	{ .compatible = "renesas,isl68239", .data = (void *)raa_dmpvr2_3rail },
+	{
+		.compatible = "isil,isl68137",
+		.data = (void *)raa_dmpvr1_2rail,
+	}, {
+		.compatible = "renesas,isl68220",
+		.data = (void *)raa_dmpvr2_2rail,
+	}, {
+		.compatible = "renesas,isl68221",
+		.data = (void *)raa_dmpvr2_3rail,
+	}, {
+		.compatible = "renesas,isl68222",
+		.data = (void *)raa_dmpvr2_2rail,
+	}, {
+		.compatible = "renesas,isl68223",
+		.data = (void *)raa_dmpvr2_2rail,
+	}, {
+		.compatible = "renesas,isl68224",
+		.data = (void *)raa_dmpvr2_3rail,
+	}, {
+		.compatible = "renesas,isl68225",
+		.data = (void *)raa_dmpvr2_2rail,
+	}, {
+		.compatible = "renesas,isl68226",
+		.data = (void *)raa_dmpvr2_3rail,
+	}, {
+		.compatible = "renesas,isl68227",
+		.data = (void *)raa_dmpvr2_1rail,
+	}, {
+		.compatible = "renesas,isl68229",
+		.data = (void *)raa_dmpvr2_3rail,
+	}, {
+		.compatible = "renesas,isl68233",
+		.data = (void *)raa_dmpvr2_2rail,
+	}, {
+		.compatible = "renesas,isl68239",
+		.data = (void *)raa_dmpvr2_3rail,
+	},
 
-	{ .compatible = "renesas,isl69222", .data = (void *)raa_dmpvr2_2rail },
-	{ .compatible = "renesas,isl69223", .data = (void *)raa_dmpvr2_3rail },
-	{ .compatible = "renesas,isl69224", .data = (void *)raa_dmpvr2_2rail },
-	{ .compatible = "renesas,isl69225", .data = (void *)raa_dmpvr2_2rail },
-	{ .compatible = "renesas,isl69227", .data = (void *)raa_dmpvr2_3rail },
-	{ .compatible = "renesas,isl69228", .data = (void *)raa_dmpvr2_3rail },
-	{ .compatible = "renesas,isl69234", .data = (void *)raa_dmpvr2_2rail },
-	{ .compatible = "renesas,isl69236", .data = (void *)raa_dmpvr2_2rail },
-	{ .compatible = "renesas,isl69239", .data = (void *)raa_dmpvr2_3rail },
-	{ .compatible = "renesas,isl69242", .data = (void *)raa_dmpvr2_2rail },
-	{ .compatible = "renesas,isl69243", .data = (void *)raa_dmpvr2_1rail },
-	{ .compatible = "renesas,isl69247", .data = (void *)raa_dmpvr2_2rail },
-	{ .compatible = "renesas,isl69248", .data = (void *)raa_dmpvr2_2rail },
-	{ .compatible = "renesas,isl69254", .data = (void *)raa_dmpvr2_2rail },
-	{ .compatible = "renesas,isl69255", .data = (void *)raa_dmpvr2_2rail },
-	{ .compatible = "renesas,isl69256", .data = (void *)raa_dmpvr2_2rail },
-	{ .compatible = "renesas,isl69259", .data = (void *)raa_dmpvr2_2rail },
-	{ .compatible = "isil,isl69260", .data = (void *)raa_dmpvr2_2rail },
-	{ .compatible = "renesas,isl69268", .data = (void *)raa_dmpvr2_2rail },
-	{ .compatible = "isil,isl69269", .data = (void *)raa_dmpvr2_3rail },
-	{ .compatible = "renesas,isl69298", .data = (void *)raa_dmpvr2_2rail },
+	{
+		.compatible = "renesas,isl69222",
+		.data = (void *)raa_dmpvr2_2rail,
+	}, {
+		.compatible = "renesas,isl69223",
+		.data = (void *)raa_dmpvr2_3rail,
+	}, {
+		.compatible = "renesas,isl69224",
+		.data = (void *)raa_dmpvr2_2rail,
+	}, {
+		.compatible = "renesas,isl69225",
+		.data = (void *)raa_dmpvr2_2rail,
+	}, {
+		.compatible = "renesas,isl69227",
+		.data = (void *)raa_dmpvr2_3rail,
+	}, {
+		.compatible = "renesas,isl69228",
+		.data = (void *)raa_dmpvr2_3rail,
+	}, {
+		.compatible = "renesas,isl69234",
+		.data = (void *)raa_dmpvr2_2rail,
+	}, {
+		.compatible = "renesas,isl69236",
+		.data = (void *)raa_dmpvr2_2rail,
+	}, {
+		.compatible = "renesas,isl69239",
+		.data = (void *)raa_dmpvr2_3rail,
+	}, {
+		.compatible = "renesas,isl69242",
+		.data = (void *)raa_dmpvr2_2rail,
+	}, {
+		.compatible = "renesas,isl69243",
+		.data = (void *)raa_dmpvr2_1rail,
+	}, {
+		.compatible = "renesas,isl69247",
+		.data = (void *)raa_dmpvr2_2rail,
+	}, {
+		.compatible = "renesas,isl69248",
+		.data = (void *)raa_dmpvr2_2rail,
+	}, {
+		.compatible = "renesas,isl69254",
+		.data = (void *)raa_dmpvr2_2rail,
+	}, {
+		.compatible = "renesas,isl69255",
+		.data = (void *)raa_dmpvr2_2rail,
+	}, {
+		.compatible = "renesas,isl69256",
+		.data = (void *)raa_dmpvr2_2rail,
+	}, {
+		.compatible = "renesas,isl69259",
+		.data = (void *)raa_dmpvr2_2rail,
+	}, {
+		.compatible = "isil,isl69260",
+		.data = (void *)raa_dmpvr2_2rail,
+	}, {
+		.compatible = "renesas,isl69268",
+		.data = (void *)raa_dmpvr2_2rail,
+	}, {
+		.compatible = "isil,isl69269",
+		.data = (void *)raa_dmpvr2_3rail,
+	}, {
+		.compatible = "renesas,isl69298",
+		.data = (void *)raa_dmpvr2_2rail,
+	},
 
-	{ .compatible = "renesas,raa228000", .data = (void *)raa_dmpvr2_hv },
-	{ .compatible = "renesas,raa228004", .data = (void *)raa_dmpvr2_hv },
-	{ .compatible = "renesas,raa228006", .data = (void *)raa_dmpvr2_hv },
-	{ .compatible = "renesas,raa228228", .data = (void *)raa_dmpvr2_2rail_nontc },
-	{ .compatible = "renesas,raa228244", .data = (void *)raa_dmpvr2_2rail_nontc },
-	{ .compatible = "renesas,raa228246", .data = (void *)raa_dmpvr2_2rail_nontc },
-	{ .compatible = "renesas,raa229001", .data = (void *)raa_dmpvr2_2rail },
-	{ .compatible = "renesas,raa229004", .data = (void *)raa_dmpvr2_2rail },
-	{ .compatible = "renesas,raa229621", .data = (void *)raa_dmpvr2_2rail },
-	{ .compatible = "renesas,raa229639", .data = (void *)raa_dmpvr2_2rail_nontc },
-	{ .compatible = "renesas,raa229640", .data = (void *)raa_dmpvr2_2rail_nontc },
-	{ },
+	{
+		.compatible = "renesas,raa228000",
+		.data = (void *)raa_dmpvr2_hv,
+	}, {
+		.compatible = "renesas,raa228004",
+		.data = (void *)raa_dmpvr2_hv,
+	}, {
+		.compatible = "renesas,raa228006",
+		.data = (void *)raa_dmpvr2_hv,
+	}, {
+		.compatible = "renesas,raa228228",
+		.data = (void *)raa_dmpvr2_2rail_nontc,
+	}, {
+		.compatible = "renesas,raa228244",
+		.data = (void *)raa_dmpvr2_2rail_nontc,
+	}, {
+		.compatible = "renesas,raa228246",
+		.data = (void *)raa_dmpvr2_2rail_nontc,
+	}, {
+		.compatible = "renesas,raa229001",
+		.data = (void *)raa_dmpvr2_2rail,
+	}, {
+		.compatible = "renesas,raa229004",
+		.data = (void *)raa_dmpvr2_2rail,
+	}, {
+		.compatible = "renesas,raa229621",
+		.data = (void *)raa_dmpvr2_2rail,
+	}, {
+		.compatible = "renesas,raa229639",
+		.data = (void *)raa_dmpvr2_2rail_nontc,
+	}, {
+		.compatible = "renesas,raa229640",
+		.data = (void *)raa_dmpvr2_2rail_nontc,
+	},
+	{ }
 };
 
 MODULE_DEVICE_TABLE(of, isl68137_of_match);
diff --git a/drivers/hwmon/pmbus/lm25066.c b/drivers/hwmon/pmbus/lm25066.c
index aac5823acd9b..d766e8b38f60 100644
--- a/drivers/hwmon/pmbus/lm25066.c
+++ b/drivers/hwmon/pmbus/lm25066.c
@@ -444,22 +444,44 @@ static const struct regulator_desc lm25066_reg_desc[] = {
 #endif
 
 static const struct i2c_device_id lm25066_id[] = {
-	{ .name = "lm25056", .driver_data = lm25056 },
-	{ .name = "lm25066", .driver_data = lm25066 },
-	{ .name = "lm5064", .driver_data = lm5064 },
-	{ .name = "lm5066", .driver_data = lm5066 },
-	{ .name = "lm5066i", .driver_data = lm5066i },
+	{
+		.name = "lm25056",
+		.driver_data = lm25056,
+	}, {
+		.name = "lm25066",
+		.driver_data = lm25066,
+	}, {
+		.name = "lm5064",
+		.driver_data = lm5064,
+	}, {
+		.name = "lm5066",
+		.driver_data = lm5066,
+	}, {
+		.name = "lm5066i",
+		.driver_data = lm5066i,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, lm25066_id);
 
 static const struct of_device_id lm25066_of_match[] = {
-	{ .compatible = "ti,lm25056", .data = (void *)lm25056, },
-	{ .compatible = "ti,lm25066", .data = (void *)lm25066, },
-	{ .compatible = "ti,lm5064",  .data = (void *)lm5064,  },
-	{ .compatible = "ti,lm5066",  .data = (void *)lm5066,  },
-	{ .compatible = "ti,lm5066i", .data = (void *)lm5066i, },
-	{ },
+	{
+		.compatible = "ti,lm25056",
+		.data = (void *)lm25056,
+	}, {
+		.compatible = "ti,lm25066",
+		.data = (void *)lm25066,
+	}, {
+		.compatible = "ti,lm5064",
+		.data = (void *)lm5064,
+	}, {
+		.compatible = "ti,lm5066",
+		.data = (void *)lm5066,
+	}, {
+		.compatible = "ti,lm5066i",
+		.data = (void *)lm5066i,
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, lm25066_of_match);
 
diff --git a/drivers/hwmon/pmbus/lt3074.c b/drivers/hwmon/pmbus/lt3074.c
index 142a0c9abb31..ca61283a4f06 100644
--- a/drivers/hwmon/pmbus/lt3074.c
+++ b/drivers/hwmon/pmbus/lt3074.c
@@ -101,7 +101,7 @@ MODULE_DEVICE_TABLE(i2c, lt3074_id);
 
 static const struct of_device_id lt3074_of_match[] = {
 	{ .compatible = "adi,lt3074" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, lt3074_of_match);
 
diff --git a/drivers/hwmon/pmbus/lt7182s.c b/drivers/hwmon/pmbus/lt7182s.c
index 56911fb1ad10..50f6516b3911 100644
--- a/drivers/hwmon/pmbus/lt7182s.c
+++ b/drivers/hwmon/pmbus/lt7182s.c
@@ -177,7 +177,7 @@ MODULE_DEVICE_TABLE(i2c, lt7182s_id);
 
 static const struct of_device_id lt7182s_of_match[] = {
 	{ .compatible = "adi,lt7182s" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, lt7182s_of_match);
 
diff --git a/drivers/hwmon/pmbus/ltc2978.c b/drivers/hwmon/pmbus/ltc2978.c
index dd0ff2bf323d..cdf89a729429 100644
--- a/drivers/hwmon/pmbus/ltc2978.c
+++ b/drivers/hwmon/pmbus/ltc2978.c
@@ -564,39 +564,106 @@ static int ltc2978_write_word_data(struct i2c_client *client, int page,
 }
 
 static const struct i2c_device_id ltc2978_id[] = {
-	{ .name = "lt7170", .driver_data = lt7170 },
-	{ .name = "lt7170l", .driver_data = lt7170 },
-	{ .name = "lt7171", .driver_data = lt7171 },
-	{ .name = "lt7171l", .driver_data = lt7171 },
-	{ .name = "lt7175", .driver_data = lt7175 },
-	{ .name = "lt7176p", .driver_data = lt7176p },
-	{ .name = "ltc2972", .driver_data = ltc2972 },
-	{ .name = "ltc2974", .driver_data = ltc2974 },
-	{ .name = "ltc2975", .driver_data = ltc2975 },
-	{ .name = "ltc2977", .driver_data = ltc2977 },
-	{ .name = "ltc2978", .driver_data = ltc2978 },
-	{ .name = "ltc2979", .driver_data = ltc2979 },
-	{ .name = "ltc2980", .driver_data = ltc2980 },
-	{ .name = "ltc3880", .driver_data = ltc3880 },
-	{ .name = "ltc3882", .driver_data = ltc3882 },
-	{ .name = "ltc3883", .driver_data = ltc3883 },
-	{ .name = "ltc3884", .driver_data = ltc3884 },
-	{ .name = "ltc3886", .driver_data = ltc3886 },
-	{ .name = "ltc3887", .driver_data = ltc3887 },
-	{ .name = "ltc3889", .driver_data = ltc3889 },
-	{ .name = "ltc7132", .driver_data = ltc7132 },
-	{ .name = "ltc7841", .driver_data = ltc7841 },
-	{ .name = "ltc7880", .driver_data = ltc7880 },
-	{ .name = "ltm2987", .driver_data = ltm2987 },
-	{ .name = "ltm4664", .driver_data = ltm4664 },
-	{ .name = "ltm4673", .driver_data = ltm4673 },
-	{ .name = "ltm4675", .driver_data = ltm4675 },
-	{ .name = "ltm4676", .driver_data = ltm4676 },
-	{ .name = "ltm4677", .driver_data = ltm4677 },
-	{ .name = "ltm4678", .driver_data = ltm4678 },
-	{ .name = "ltm4680", .driver_data = ltm4680 },
-	{ .name = "ltm4686", .driver_data = ltm4686 },
-	{ .name = "ltm4700", .driver_data = ltm4700 },
+	{
+		.name = "lt7170",
+		.driver_data = lt7170,
+	}, {
+		.name = "lt7170l",
+		.driver_data = lt7170,
+	}, {
+		.name = "lt7171",
+		.driver_data = lt7171,
+	}, {
+		.name = "lt7171l",
+		.driver_data = lt7171,
+	}, {
+		.name = "lt7175",
+		.driver_data = lt7175,
+	}, {
+		.name = "lt7176p",
+		.driver_data = lt7176p,
+	}, {
+		.name = "ltc2972",
+		.driver_data = ltc2972,
+	}, {
+		.name = "ltc2974",
+		.driver_data = ltc2974,
+	}, {
+		.name = "ltc2975",
+		.driver_data = ltc2975,
+	}, {
+		.name = "ltc2977",
+		.driver_data = ltc2977,
+	}, {
+		.name = "ltc2978",
+		.driver_data = ltc2978,
+	}, {
+		.name = "ltc2979",
+		.driver_data = ltc2979,
+	}, {
+		.name = "ltc2980",
+		.driver_data = ltc2980,
+	}, {
+		.name = "ltc3880",
+		.driver_data = ltc3880,
+	}, {
+		.name = "ltc3882",
+		.driver_data = ltc3882,
+	}, {
+		.name = "ltc3883",
+		.driver_data = ltc3883,
+	}, {
+		.name = "ltc3884",
+		.driver_data = ltc3884,
+	}, {
+		.name = "ltc3886",
+		.driver_data = ltc3886,
+	}, {
+		.name = "ltc3887",
+		.driver_data = ltc3887,
+	}, {
+		.name = "ltc3889",
+		.driver_data = ltc3889,
+	}, {
+		.name = "ltc7132",
+		.driver_data = ltc7132,
+	}, {
+		.name = "ltc7841",
+		.driver_data = ltc7841,
+	}, {
+		.name = "ltc7880",
+		.driver_data = ltc7880,
+	}, {
+		.name = "ltm2987",
+		.driver_data = ltm2987,
+	}, {
+		.name = "ltm4664",
+		.driver_data = ltm4664,
+	}, {
+		.name = "ltm4673",
+		.driver_data = ltm4673,
+	}, {
+		.name = "ltm4675",
+		.driver_data = ltm4675,
+	}, {
+		.name = "ltm4676",
+		.driver_data = ltm4676,
+	}, {
+		.name = "ltm4677",
+		.driver_data = ltm4677,
+	}, {
+		.name = "ltm4678",
+		.driver_data = ltm4678,
+	}, {
+		.name = "ltm4680",
+		.driver_data = ltm4680,
+	}, {
+		.name = "ltm4686",
+		.driver_data = ltm4686,
+	}, {
+		.name = "ltm4700",
+		.driver_data = ltm4700,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, ltc2978_id);
diff --git a/drivers/hwmon/pmbus/ltc4286.c b/drivers/hwmon/pmbus/ltc4286.c
index ffd46a53c514..0f7b9eb6c73e 100644
--- a/drivers/hwmon/pmbus/ltc4286.c
+++ b/drivers/hwmon/pmbus/ltc4286.c
@@ -141,7 +141,7 @@ static struct pmbus_driver_info ltc4286_info = {
 static const struct i2c_device_id ltc4286_id[] = {
 	{ .name = "ltc4286" },
 	{ .name = "ltc4287" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(i2c, ltc4286_id);
 
@@ -248,7 +248,7 @@ static int ltc4286_probe(struct i2c_client *client)
 static const struct of_device_id ltc4286_of_match[] = {
 	{ .compatible = "lltc,ltc4286" },
 	{ .compatible = "lltc,ltc4287" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ltc4286_of_match);
 
diff --git a/drivers/hwmon/pmbus/lx1308.c b/drivers/hwmon/pmbus/lx1308.c
index 0b88c47c2a2a..9f4e79c61c2a 100644
--- a/drivers/hwmon/pmbus/lx1308.c
+++ b/drivers/hwmon/pmbus/lx1308.c
@@ -135,7 +135,6 @@ static const struct of_device_id lx1308_of_match[] = {
 	{ .compatible = "luxshare,lx1308" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(of, lx1308_of_match);
 
 static const struct i2c_device_id lx1308_id[] = {
diff --git a/drivers/hwmon/pmbus/max16064.c b/drivers/hwmon/pmbus/max16064.c
index 351a1f535999..1d99d124e927 100644
--- a/drivers/hwmon/pmbus/max16064.c
+++ b/drivers/hwmon/pmbus/max16064.c
@@ -94,7 +94,6 @@ static const struct i2c_device_id max16064_id[] = {
 	{ .name = "max16064" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, max16064_id);
 
 /* This is the driver that will be inserted */
diff --git a/drivers/hwmon/pmbus/max16601.c b/drivers/hwmon/pmbus/max16601.c
index f9138fc01481..b1774273902c 100644
--- a/drivers/hwmon/pmbus/max16601.c
+++ b/drivers/hwmon/pmbus/max16601.c
@@ -278,10 +278,19 @@ static void max16601_remove(void *_data)
 }
 
 static const struct i2c_device_id max16601_id[] = {
-	{ .name = "max16508", .driver_data = max16508 },
-	{ .name = "max16600", .driver_data = max16600 },
-	{ .name = "max16601", .driver_data = max16601 },
-	{ .name = "max16602", .driver_data = max16602 },
+	{
+		.name = "max16508",
+		.driver_data = max16508,
+	}, {
+		.name = "max16600",
+		.driver_data = max16600,
+	}, {
+		.name = "max16601",
+		.driver_data = max16601,
+	}, {
+		.name = "max16602",
+		.driver_data = max16602,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, max16601_id);
diff --git a/drivers/hwmon/pmbus/max20730.c b/drivers/hwmon/pmbus/max20730.c
index 322ee8ec1128..ad12c46fdb0d 100644
--- a/drivers/hwmon/pmbus/max20730.c
+++ b/drivers/hwmon/pmbus/max20730.c
@@ -754,21 +754,38 @@ static int max20730_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id max20730_id[] = {
-	{ .name = "max20710", .driver_data = max20710 },
-	{ .name = "max20730", .driver_data = max20730 },
-	{ .name = "max20734", .driver_data = max20734 },
-	{ .name = "max20743", .driver_data = max20743 },
+	{
+		.name = "max20710",
+		.driver_data = max20710,
+	}, {
+		.name = "max20730",
+		.driver_data = max20730,
+	}, {
+		.name = "max20734",
+		.driver_data = max20734,
+	}, {
+		.name = "max20743",
+		.driver_data = max20743,
+	},
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, max20730_id);
 
 static const struct of_device_id max20730_of_match[] = {
-	{ .compatible = "maxim,max20710", .data = (void *)max20710 },
-	{ .compatible = "maxim,max20730", .data = (void *)max20730 },
-	{ .compatible = "maxim,max20734", .data = (void *)max20734 },
-	{ .compatible = "maxim,max20743", .data = (void *)max20743 },
-	{ },
+	{
+		.compatible = "maxim,max20710",
+		.data = (void *)max20710,
+	}, {
+		.compatible = "maxim,max20730",
+		.data = (void *)max20730,
+	}, {
+		.compatible = "maxim,max20734",
+		.data = (void *)max20734,
+	}, {
+		.compatible = "maxim,max20743",
+		.data = (void *)max20743,
+	},
+	{ }
 };
 
 MODULE_DEVICE_TABLE(of, max20730_of_match);
diff --git a/drivers/hwmon/pmbus/max20751.c b/drivers/hwmon/pmbus/max20751.c
index 71a1f7894cb1..108e9d8bab94 100644
--- a/drivers/hwmon/pmbus/max20751.c
+++ b/drivers/hwmon/pmbus/max20751.c
@@ -51,17 +51,26 @@ static int max20751_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id max20751_id[] = {
-	{ .name = "max20751", .driver_data = max20751 },
-	{ .name = "max20754", .driver_data = max20754 },
+	{
+		.name = "max20751",
+		.driver_data = max20751,
+	}, {
+		.name = "max20754",
+		.driver_data = max20754,
+	},
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, max20751_id);
 
 static const struct of_device_id max20751_of_match[] = {
-	{ .compatible = "maxim,max20751", .data = (void *)max20751 },
-	{ .compatible = "maxim,max20754", .data = (void *)max20754 },
-	{ },
+	{
+		.compatible = "maxim,max20751",
+		.data = (void *)max20751,
+	}, {
+		.compatible = "maxim,max20754",
+		.data = (void *)max20754,
+	},
+	{ }
 };
 
 MODULE_DEVICE_TABLE(of, max20751_of_match);
diff --git a/drivers/hwmon/pmbus/max20826.c b/drivers/hwmon/pmbus/max20826.c
index c7f474c34723..3fd2d9c29f0e 100644
--- a/drivers/hwmon/pmbus/max20826.c
+++ b/drivers/hwmon/pmbus/max20826.c
@@ -1009,21 +1009,43 @@ static const struct max20826_chip_info chip_info_max20916 = {
 };
 
 static const struct i2c_device_id max20826_id[] = {
-	{ .name = "max20826", .driver_data = (kernel_ulong_t)&chip_info_max20826 },
-	{ .name = "max20855b", .driver_data = (kernel_ulong_t)&chip_info_max20855b },
-	{ .name = "max20908", .driver_data = (kernel_ulong_t)&chip_info_max20908 },
-	{ .name = "max20912", .driver_data = (kernel_ulong_t)&chip_info_max20912 },
-	{ .name = "max20916", .driver_data = (kernel_ulong_t)&chip_info_max20916 },
+	{
+		.name = "max20826",
+		.driver_data = (kernel_ulong_t)&chip_info_max20826,
+	}, {
+		.name = "max20855b",
+		.driver_data = (kernel_ulong_t)&chip_info_max20855b,
+	}, {
+		.name = "max20908",
+		.driver_data = (kernel_ulong_t)&chip_info_max20908,
+	}, {
+		.name = "max20912",
+		.driver_data = (kernel_ulong_t)&chip_info_max20912,
+	}, {
+		.name = "max20916",
+		.driver_data = (kernel_ulong_t)&chip_info_max20916,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, max20826_id);
 
 static const struct of_device_id max20826_of_match[] = {
-	{ .compatible = "adi,max20826", .data = &chip_info_max20826 },
-	{ .compatible = "adi,max20855b", .data = &chip_info_max20855b },
-	{ .compatible = "adi,max20908", .data = &chip_info_max20908 },
-	{ .compatible = "adi,max20912", .data = &chip_info_max20912 },
-	{ .compatible = "adi,max20916", .data = &chip_info_max20916 },
+	{
+		.compatible = "adi,max20826",
+		.data = &chip_info_max20826,
+	}, {
+		.compatible = "adi,max20855b",
+		.data = &chip_info_max20855b,
+	}, {
+		.compatible = "adi,max20908",
+		.data = &chip_info_max20908,
+	}, {
+		.compatible = "adi,max20912",
+		.data = &chip_info_max20912,
+	}, {
+		.compatible = "adi,max20916",
+		.data = &chip_info_max20916,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(of, max20826_of_match);
diff --git a/drivers/hwmon/pmbus/max20860a.c b/drivers/hwmon/pmbus/max20860a.c
index b14e8df57467..a669af6b4251 100644
--- a/drivers/hwmon/pmbus/max20860a.c
+++ b/drivers/hwmon/pmbus/max20860a.c
@@ -40,13 +40,13 @@ static int max20860a_probe(struct i2c_client *client)
 
 static const struct i2c_device_id max20860a_id[] = {
 	{ .name = "max20860a" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(i2c, max20860a_id);
 
 static const struct of_device_id max20860a_of_match[] = {
 	{ .compatible = "adi,max20860a" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, max20860a_of_match);
 
diff --git a/drivers/hwmon/pmbus/max31785.c b/drivers/hwmon/pmbus/max31785.c
index 1816744e2d79..4da4c9c941e6 100644
--- a/drivers/hwmon/pmbus/max31785.c
+++ b/drivers/hwmon/pmbus/max31785.c
@@ -452,14 +452,13 @@ static const struct i2c_device_id max31785_id[] = {
 	{ .name = "max31785b" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, max31785_id);
 
 static const struct of_device_id max31785_of_match[] = {
 	{ .compatible = "maxim,max31785" },
 	{ .compatible = "maxim,max31785a" },
 	{ .compatible = "maxim,max31785b" },
-	{ },
+	{ }
 };
 
 MODULE_DEVICE_TABLE(of, max31785_of_match);
diff --git a/drivers/hwmon/pmbus/max34440.c b/drivers/hwmon/pmbus/max34440.c
index 818567309396..f65c1bc19f9f 100644
--- a/drivers/hwmon/pmbus/max34440.c
+++ b/drivers/hwmon/pmbus/max34440.c
@@ -858,18 +858,43 @@ static int max34440_probe(struct i2c_client *client)
 
 /* ADPM12300 is just ADPM12250 with higher power capacity. Reuses driver data */
 static const struct i2c_device_id max34440_id[] = {
-	{ .name = "adpm12160", .driver_data = adpm12160 },
-	{ .name = "adpm12200", .driver_data = adpm12200 },
-	{ .name = "adpm12250", .driver_data = adpm12250 },
-	{ .name = "adpm12300", .driver_data = adpm12250 },
-	{ .name = "adpm12886", .driver_data = adpm12886 },
-	{ .name = "max34440", .driver_data = max34440 },
-	{ .name = "max34441", .driver_data = max34441 },
-	{ .name = "max34446", .driver_data = max34446 },
-	{ .name = "max34451", .driver_data = max34451 },
-	{ .name = "max34452", .driver_data = max34452 },
-	{ .name = "max34460", .driver_data = max34460 },
-	{ .name = "max34461", .driver_data = max34461 },
+	{
+		.name = "adpm12160",
+		.driver_data = adpm12160,
+	}, {
+		.name = "adpm12200",
+		.driver_data = adpm12200,
+	}, {
+		.name = "adpm12250",
+		.driver_data = adpm12250,
+	}, {
+		.name = "adpm12300",
+		.driver_data = adpm12250,
+	}, {
+		.name = "adpm12886",
+		.driver_data = adpm12886,
+	}, {
+		.name = "max34440",
+		.driver_data = max34440,
+	}, {
+		.name = "max34441",
+		.driver_data = max34441,
+	}, {
+		.name = "max34446",
+		.driver_data = max34446,
+	}, {
+		.name = "max34451",
+		.driver_data = max34451,
+	}, {
+		.name = "max34452",
+		.driver_data = max34452,
+	}, {
+		.name = "max34460",
+		.driver_data = max34460,
+	}, {
+		.name = "max34461",
+		.driver_data = max34461,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, max34440_id);
diff --git a/drivers/hwmon/pmbus/max8688.c b/drivers/hwmon/pmbus/max8688.c
index 212b28fa4bf2..7402be392770 100644
--- a/drivers/hwmon/pmbus/max8688.c
+++ b/drivers/hwmon/pmbus/max8688.c
@@ -174,7 +174,6 @@ static const struct i2c_device_id max8688_id[] = {
 	{ .name = "max8688" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, max8688_id);
 
 /* This is the driver that will be inserted */
diff --git a/drivers/hwmon/pmbus/mp2856.c b/drivers/hwmon/pmbus/mp2856.c
index 4f7ac54c6ed8..00210e24620b 100644
--- a/drivers/hwmon/pmbus/mp2856.c
+++ b/drivers/hwmon/pmbus/mp2856.c
@@ -54,11 +54,15 @@ static const int mp2856_max_phases[][MP2856_PAGE_NUM] = {
 };
 
 static const struct i2c_device_id mp2856_id[] = {
-	{ .name = "mp2856", .driver_data = mp2856 },
-	{ .name = "mp2857", .driver_data = mp2857 },
+	{
+		.name = "mp2856",
+		.driver_data = mp2856,
+	}, {
+		.name = "mp2857",
+		.driver_data = mp2857,
+	},
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, mp2856_id);
 
 struct mp2856_data {
@@ -442,9 +446,14 @@ static int mp2856_probe(struct i2c_client *client)
 }
 
 static const struct of_device_id mp2856_of_match[] = {
-	{.compatible = "mps,mp2856", .data = (void *)mp2856},
-	{.compatible = "mps,mp2857", .data = (void *)mp2857},
-	{}
+	{
+		.compatible = "mps,mp2856",
+		.data = (void *)mp2856,
+	}, {
+		.compatible = "mps,mp2857",
+		.data = (void *)mp2857,
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mp2856_of_match);
 
diff --git a/drivers/hwmon/pmbus/mp2888.c b/drivers/hwmon/pmbus/mp2888.c
index d460958338aa..155b807293a6 100644
--- a/drivers/hwmon/pmbus/mp2888.c
+++ b/drivers/hwmon/pmbus/mp2888.c
@@ -381,12 +381,11 @@ static const struct i2c_device_id mp2888_id[] = {
 	{ .name = "mp2888" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, mp2888_id);
 
 static const struct of_device_id mp2888_of_match[] = {
-	{.compatible = "mps,mp2888"},
-	{}
+	{ .compatible = "mps,mp2888" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mp2888_of_match);
 
diff --git a/drivers/hwmon/pmbus/mp2891.c b/drivers/hwmon/pmbus/mp2891.c
index 31efa0fb9d40..9b065a7f16c9 100644
--- a/drivers/hwmon/pmbus/mp2891.c
+++ b/drivers/hwmon/pmbus/mp2891.c
@@ -578,8 +578,8 @@ static const struct i2c_device_id mp2891_id[] = {
 MODULE_DEVICE_TABLE(i2c, mp2891_id);
 
 static const struct of_device_id mp2891_of_match[] = {
-	{.compatible = "mps,mp2891"},
-	{}
+	{ .compatible = "mps,mp2891" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mp2891_of_match);
 
diff --git a/drivers/hwmon/pmbus/mp2925.c b/drivers/hwmon/pmbus/mp2925.c
index 49a0fbbfa920..4d0b0d8bbe36 100644
--- a/drivers/hwmon/pmbus/mp2925.c
+++ b/drivers/hwmon/pmbus/mp2925.c
@@ -312,9 +312,9 @@ static const struct i2c_device_id mp2925_id[] = {
 MODULE_DEVICE_TABLE(i2c, mp2925_id);
 
 static const struct of_device_id mp2925_of_match[] = {
-	{.compatible = "mps,mp2925"},
-	{.compatible = "mps,mp2929"},
-	{}
+	{ .compatible = "mps,mp2925" },
+	{ .compatible = "mps,mp2929" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mp2925_of_match);
 
diff --git a/drivers/hwmon/pmbus/mp29502.c b/drivers/hwmon/pmbus/mp29502.c
index 063d1376f329..09c225cb390a 100644
--- a/drivers/hwmon/pmbus/mp29502.c
+++ b/drivers/hwmon/pmbus/mp29502.c
@@ -647,8 +647,8 @@ static const struct i2c_device_id mp29502_id[] = {
 MODULE_DEVICE_TABLE(i2c, mp29502_id);
 
 static const struct of_device_id mp29502_of_match[] = {
-	{.compatible = "mps,mp29502"},
-	{}
+	{ .compatible = "mps,mp29502" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mp29502_of_match);
 
diff --git a/drivers/hwmon/pmbus/mp2975.c b/drivers/hwmon/pmbus/mp2975.c
index 4eba171ab87b..43eb603faf82 100644
--- a/drivers/hwmon/pmbus/mp2975.c
+++ b/drivers/hwmon/pmbus/mp2975.c
@@ -1079,17 +1079,31 @@ static int mp2975_probe(struct i2c_client *client)
 }
 
 static const struct of_device_id mp2975_of_match[] = {
-	{.compatible = "mps,mp2971", .data = &mp2975_ddinfo[mp2971]},
-	{.compatible = "mps,mp2973", .data = &mp2975_ddinfo[mp2973]},
-	{.compatible = "mps,mp2975", .data = &mp2975_ddinfo[mp2975]},
-	{}
+	{
+		.compatible = "mps,mp2971",
+		.data = &mp2975_ddinfo[mp2971],
+	}, {
+		.compatible = "mps,mp2973",
+		.data = &mp2975_ddinfo[mp2973],
+	}, {
+		.compatible = "mps,mp2975",
+		.data = &mp2975_ddinfo[mp2975],
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mp2975_of_match);
 
 static const struct i2c_device_id mp2975_id[] = {
-	{ .name = "mp2971", .driver_data = (kernel_ulong_t)&mp2975_ddinfo[mp2971] },
-	{ .name = "mp2973", .driver_data = (kernel_ulong_t)&mp2975_ddinfo[mp2973] },
-	{ .name = "mp2975", .driver_data = (kernel_ulong_t)&mp2975_ddinfo[mp2975] },
+	{
+		.name = "mp2971",
+		.driver_data = (kernel_ulong_t)&mp2975_ddinfo[mp2971],
+	}, {
+		.name = "mp2973",
+		.driver_data = (kernel_ulong_t)&mp2975_ddinfo[mp2973],
+	}, {
+		.name = "mp2975",
+		.driver_data = (kernel_ulong_t)&mp2975_ddinfo[mp2975],
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, mp2975_id);
diff --git a/drivers/hwmon/pmbus/mp2985.c b/drivers/hwmon/pmbus/mp2985.c
index 6f9d7f8be822..22d11ceffe4f 100644
--- a/drivers/hwmon/pmbus/mp2985.c
+++ b/drivers/hwmon/pmbus/mp2985.c
@@ -375,13 +375,13 @@ static int mp2985_probe(struct i2c_client *client)
 
 static const struct i2c_device_id mp2985_id[] = {
 	{ .name = "mp2985" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(i2c, mp2985_id);
 
 static const struct of_device_id mp2985_of_match[] = {
-	{.compatible = "mps,mp2985"},
-	{}
+	{ .compatible = "mps,mp2985" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mp2985_of_match);
 
diff --git a/drivers/hwmon/pmbus/mp2993.c b/drivers/hwmon/pmbus/mp2993.c
index fdee2ecaf934..4b85d76540e0 100644
--- a/drivers/hwmon/pmbus/mp2993.c
+++ b/drivers/hwmon/pmbus/mp2993.c
@@ -239,8 +239,8 @@ static const struct i2c_device_id mp2993_id[] = {
 MODULE_DEVICE_TABLE(i2c, mp2993_id);
 
 static const struct of_device_id mp2993_of_match[] = {
-	{.compatible = "mps,mp2993"},
-	{}
+	{ .compatible = "mps,mp2993" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mp2993_of_match);
 
diff --git a/drivers/hwmon/pmbus/mp5023.c b/drivers/hwmon/pmbus/mp5023.c
index 0aaf4f37b79c..df0642c616d5 100644
--- a/drivers/hwmon/pmbus/mp5023.c
+++ b/drivers/hwmon/pmbus/mp5023.c
@@ -45,10 +45,9 @@ static int mp5023_probe(struct i2c_client *client)
 }
 
 static const struct of_device_id mp5023_of_match[] = {
-	{ .compatible = "mps,mp5023", },
-	{}
+	{ .compatible = "mps,mp5023" },
+	{ }
 };
-
 MODULE_DEVICE_TABLE(of, mp5023_of_match);
 
 static struct i2c_driver mp5023_driver = {
diff --git a/drivers/hwmon/pmbus/mp5920.c b/drivers/hwmon/pmbus/mp5920.c
index 5c61b3c610d1..a7e0bd6d7b1b 100644
--- a/drivers/hwmon/pmbus/mp5920.c
+++ b/drivers/hwmon/pmbus/mp5920.c
@@ -63,7 +63,6 @@ static const struct of_device_id mp5920_of_match[] = {
 	{ .compatible = "mps,mp5920" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(of, mp5920_of_match);
 
 static const struct i2c_device_id mp5920_id[] = {
diff --git a/drivers/hwmon/pmbus/mp5926.c b/drivers/hwmon/pmbus/mp5926.c
index f984cf3f8691..8e9cbfa3fa25 100644
--- a/drivers/hwmon/pmbus/mp5926.c
+++ b/drivers/hwmon/pmbus/mp5926.c
@@ -163,7 +163,7 @@ MODULE_DEVICE_TABLE(i2c, mp5926_id);
 
 static const struct of_device_id mp5926_of_match[] = {
 	{ .compatible = "mps,mp5926" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mp5926_of_match);
 
diff --git a/drivers/hwmon/pmbus/mp5990.c b/drivers/hwmon/pmbus/mp5990.c
index c5d597d48c7b..8c5e15b5848a 100644
--- a/drivers/hwmon/pmbus/mp5990.c
+++ b/drivers/hwmon/pmbus/mp5990.c
@@ -148,8 +148,13 @@ static struct pmbus_driver_info mp5998_info = {
 };
 
 static const struct i2c_device_id mp5990_id[] = {
-	{ .name = "mp5990", .driver_data = mp5990 },
-	{ .name = "mp5998", .driver_data = mp5998 },
+	{
+		.name = "mp5990",
+		.driver_data = mp5990,
+	}, {
+		.name = "mp5998",
+		.driver_data = mp5998,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, mp5990_id);
@@ -208,9 +213,14 @@ static int mp5990_probe(struct i2c_client *client)
 }
 
 static const struct of_device_id mp5990_of_match[] = {
-	{ .compatible = "mps,mp5990", .data = (void *)mp5990 },
-	{ .compatible = "mps,mp5998", .data = (void *)mp5998 },
-	{}
+	{
+		.compatible = "mps,mp5990",
+		.data = (void *)mp5990,
+	}, {
+		.compatible = "mps,mp5998",
+		.data = (void *)mp5998,
+	},
+	{ }
 };
 
 static struct i2c_driver mp5990_driver = {
diff --git a/drivers/hwmon/pmbus/mp9941.c b/drivers/hwmon/pmbus/mp9941.c
index df4a5656e2c7..0a7b1b0f5342 100644
--- a/drivers/hwmon/pmbus/mp9941.c
+++ b/drivers/hwmon/pmbus/mp9941.c
@@ -297,8 +297,8 @@ static const struct i2c_device_id mp9941_id[] = {
 MODULE_DEVICE_TABLE(i2c, mp9941_id);
 
 static const struct of_device_id mp9941_of_match[] = {
-	{.compatible = "mps,mp9941"},
-	{}
+	{ .compatible = "mps,mp9941" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mp9941_of_match);
 
diff --git a/drivers/hwmon/pmbus/mp9945.c b/drivers/hwmon/pmbus/mp9945.c
index 2eb409556c8a..fc5b9e4824bd 100644
--- a/drivers/hwmon/pmbus/mp9945.c
+++ b/drivers/hwmon/pmbus/mp9945.c
@@ -223,9 +223,9 @@ static const struct i2c_device_id mp9945_id[] = {
 MODULE_DEVICE_TABLE(i2c, mp9945_id);
 
 static const struct of_device_id mp9945_of_match[] = {
-	{.compatible = "mps,mp9945"},
-	{.compatible = "mps,mp9946"},
-	{}
+	{ .compatible = "mps,mp9945" },
+	{ .compatible = "mps,mp9946" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mp9945_of_match);
 
diff --git a/drivers/hwmon/pmbus/mpq7932.c b/drivers/hwmon/pmbus/mpq7932.c
index 822177adbb3f..b775aa51800f 100644
--- a/drivers/hwmon/pmbus/mpq7932.c
+++ b/drivers/hwmon/pmbus/mpq7932.c
@@ -138,9 +138,14 @@ static int mpq7932_probe(struct i2c_client *client)
 }
 
 static const struct of_device_id mpq7932_of_match[] = {
-	{ .compatible = "mps,mpq2286", .data = (void *)MPQ2286_NUM_PAGES },
-	{ .compatible = "mps,mpq7932", .data = (void *)MPQ7932_NUM_PAGES },
-	{},
+	{
+		.compatible = "mps,mpq2286",
+		.data = (void *)MPQ2286_NUM_PAGES,
+	}, {
+		.compatible = "mps,mpq7932",
+		.data = (void *)MPQ7932_NUM_PAGES,
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mpq7932_of_match);
 
diff --git a/drivers/hwmon/pmbus/mpq82d00.c b/drivers/hwmon/pmbus/mpq82d00.c
index 4237f3242e24..918f8c3e37ac 100644
--- a/drivers/hwmon/pmbus/mpq82d00.c
+++ b/drivers/hwmon/pmbus/mpq82d00.c
@@ -221,14 +221,14 @@ static int mpq82d00_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id mpq82d00_id[] = {
-	{.name = "mpq82d00"},
-	{}
+	{ .name = "mpq82d00" },
+	{ }
 };
 MODULE_DEVICE_TABLE(i2c, mpq82d00_id);
 
 static const struct of_device_id mpq82d00_of_match[] = {
-	{.compatible = "mps,mpq82d00"},
-	{}
+	{ .compatible = "mps,mpq82d00" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mpq82d00_of_match);
 
diff --git a/drivers/hwmon/pmbus/mpq8646.c b/drivers/hwmon/pmbus/mpq8646.c
index 641c313de3ac..8de11bafa96e 100644
--- a/drivers/hwmon/pmbus/mpq8646.c
+++ b/drivers/hwmon/pmbus/mpq8646.c
@@ -360,13 +360,13 @@ static int mpq8646_nvmem_read(void *data, unsigned int offset, void *val,
 
 static const struct i2c_device_id mpq8646_id[] = {
 	{ .name = "mpq8646" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(i2c, mpq8646_id);
 
 static const struct of_device_id mpq8646_of_match[] = {
 	{ .compatible = "mps,mpq8646" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mpq8646_of_match);
 
diff --git a/drivers/hwmon/pmbus/mpq8785.c b/drivers/hwmon/pmbus/mpq8785.c
index 2409e67cd028..1b755f2393d0 100644
--- a/drivers/hwmon/pmbus/mpq8785.c
+++ b/drivers/hwmon/pmbus/mpq8785.c
@@ -110,20 +110,38 @@ static struct pmbus_driver_info mpq8785_info = {
 };
 
 static const struct i2c_device_id mpq8785_id[] = {
-	{ .name = "mpm3695", .driver_data = mpm3695 },
-	{ .name = "mpm3695-25", .driver_data = mpm3695_25 },
-	{ .name = "mpm82504", .driver_data = mpm82504 },
-	{ .name = "mpq8785", .driver_data = mpq8785 },
+	{
+		.name = "mpm3695",
+		.driver_data = mpm3695,
+	}, {
+		.name = "mpm3695-25",
+		.driver_data = mpm3695_25,
+	}, {
+		.name = "mpm82504",
+		.driver_data = mpm82504,
+	}, {
+		.name = "mpq8785",
+		.driver_data = mpq8785,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, mpq8785_id);
 
 static const struct of_device_id mpq8785_of_match[] = {
-	{ .compatible = "mps,mpm3695", .data = (void *)mpm3695 },
-	{ .compatible = "mps,mpm3695-25", .data = (void *)mpm3695_25 },
-	{ .compatible = "mps,mpm82504", .data = (void *)mpm82504 },
-	{ .compatible = "mps,mpq8785", .data = (void *)mpq8785 },
-	{}
+	{
+		.compatible = "mps,mpm3695",
+		.data = (void *)mpm3695,
+	}, {
+		.compatible = "mps,mpm3695-25",
+		.data = (void *)mpm3695_25,
+	}, {
+		.compatible = "mps,mpm82504",
+		.data = (void *)mpm82504,
+	}, {
+		.compatible = "mps,mpq8785",
+		.data = (void *)mpq8785,
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, mpq8785_of_match);
 
diff --git a/drivers/hwmon/pmbus/pim4328.c b/drivers/hwmon/pmbus/pim4328.c
index cfe318f75b33..672e924f4b02 100644
--- a/drivers/hwmon/pmbus/pim4328.c
+++ b/drivers/hwmon/pmbus/pim4328.c
@@ -39,14 +39,31 @@ struct pim4328_data {
 #define PIM4328_MFR_READ_STATUS		0xd0
 
 static const struct i2c_device_id pim4328_id[] = {
-	{ .name = "bmr455", .driver_data = pim4328 },
-	{ .name = "pim4006", .driver_data = pim4006 },
-	{ .name = "pim4106", .driver_data = pim4006 },
-	{ .name = "pim4206", .driver_data = pim4006 },
-	{ .name = "pim4306", .driver_data = pim4006 },
-	{ .name = "pim4328", .driver_data = pim4328 },
-	{ .name = "pim4406", .driver_data = pim4006 },
-	{ .name = "pim4820", .driver_data = pim4820 },
+	{
+		.name = "bmr455",
+		.driver_data = pim4328,
+	}, {
+		.name = "pim4006",
+		.driver_data = pim4006,
+	}, {
+		.name = "pim4106",
+		.driver_data = pim4006,
+	}, {
+		.name = "pim4206",
+		.driver_data = pim4006,
+	}, {
+		.name = "pim4306",
+		.driver_data = pim4006,
+	}, {
+		.name = "pim4328",
+		.driver_data = pim4328,
+	}, {
+		.name = "pim4406",
+		.driver_data = pim4006,
+	}, {
+		.name = "pim4820",
+		.driver_data = pim4820,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, pim4328_id);
diff --git a/drivers/hwmon/pmbus/pli1209bc.c b/drivers/hwmon/pmbus/pli1209bc.c
index d5ab085a2273..53288e99ed13 100644
--- a/drivers/hwmon/pmbus/pli1209bc.c
+++ b/drivers/hwmon/pmbus/pli1209bc.c
@@ -120,13 +120,12 @@ static const struct i2c_device_id pli1209bc_id[] = {
 	{ .name = "pli1209bc" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, pli1209bc_id);
 
 #ifdef CONFIG_OF
 static const struct of_device_id pli1209bc_of_match[] = {
 	{ .compatible = "vicor,pli1209bc" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, pli1209bc_of_match);
 #endif
diff --git a/drivers/hwmon/pmbus/pm6764tr.c b/drivers/hwmon/pmbus/pm6764tr.c
index 228c6c0dc423..d8518fbd6d6f 100644
--- a/drivers/hwmon/pmbus/pm6764tr.c
+++ b/drivers/hwmon/pmbus/pm6764tr.c
@@ -54,8 +54,8 @@ static const struct i2c_device_id pm6764tr_id[] = {
 MODULE_DEVICE_TABLE(i2c, pm6764tr_id);
 
 static const struct of_device_id pm6764tr_of_match[] = {
-	{.compatible = "st,pm6764tr"},
-	{}
+	{ .compatible = "st,pm6764tr" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, pm6764tr_of_match);
 
diff --git a/drivers/hwmon/pmbus/pmbus.c b/drivers/hwmon/pmbus/pmbus.c
index f239dafbf984..2148f2862497 100644
--- a/drivers/hwmon/pmbus/pmbus.c
+++ b/drivers/hwmon/pmbus/pmbus.c
@@ -212,42 +212,108 @@ static const struct pmbus_device_info pmbus_info_one_status = {
  * Use driver_data to set the number of pages supported by the chip.
  */
 static const struct i2c_device_id pmbus_id[] = {
-	{ .name = "adp4000", .driver_data = (kernel_ulong_t)&pmbus_info_one },
-	{ .name = "bmr310", .driver_data = (kernel_ulong_t)&pmbus_info_one_status },
-	{ .name = "bmr316", .driver_data = (kernel_ulong_t)&pmbus_info_one},
-	{ .name = "bmr321", .driver_data = (kernel_ulong_t)&pmbus_info_one},
-	{ .name = "bmr350", .driver_data = (kernel_ulong_t)&pmbus_info_one},
-	{ .name = "bmr351", .driver_data = (kernel_ulong_t)&pmbus_info_one},
-	{ .name = "bmr453", .driver_data = (kernel_ulong_t)&pmbus_info_one },
-	{ .name = "bmr454", .driver_data = (kernel_ulong_t)&pmbus_info_one },
-	{ .name = "bmr456", .driver_data = (kernel_ulong_t)&pmbus_info_one },
-	{ .name = "bmr457", .driver_data = (kernel_ulong_t)&pmbus_info_one },
-	{ .name = "bmr458", .driver_data = (kernel_ulong_t)&pmbus_info_one_status },
-	{ .name = "bmr480", .driver_data = (kernel_ulong_t)&pmbus_info_one_status },
-	{ .name = "bmr490", .driver_data = (kernel_ulong_t)&pmbus_info_one_status },
-	{ .name = "bmr491", .driver_data = (kernel_ulong_t)&pmbus_info_one_status },
-	{ .name = "bmr492", .driver_data = (kernel_ulong_t)&pmbus_info_one },
-	{ .name = "dps460", .driver_data = (kernel_ulong_t)&pmbus_info_one_skip },
-	{ .name = "dps650ab", .driver_data = (kernel_ulong_t)&pmbus_info_one_skip },
-	{ .name = "dps800", .driver_data = (kernel_ulong_t)&pmbus_info_one_skip },
-	{ .name = "max20796", .driver_data = (kernel_ulong_t)&pmbus_info_one },
-	{ .name = "mdt040", .driver_data = (kernel_ulong_t)&pmbus_info_one },
-	{ .name = "ncp4200", .driver_data = (kernel_ulong_t)&pmbus_info_one },
-	{ .name = "ncp4208", .driver_data = (kernel_ulong_t)&pmbus_info_one },
-	{ .name = "pdt003", .driver_data = (kernel_ulong_t)&pmbus_info_one },
-	{ .name = "pdt006", .driver_data = (kernel_ulong_t)&pmbus_info_one },
-	{ .name = "pdt012", .driver_data = (kernel_ulong_t)&pmbus_info_one },
-	{ .name = "pmbus", .driver_data = (kernel_ulong_t)&pmbus_info_zero },
-	{ .name = "sgd009", .driver_data = (kernel_ulong_t)&pmbus_info_one_skip },
-	{ .name = "tps40400", .driver_data = (kernel_ulong_t)&pmbus_info_one },
-	{ .name = "tps544b20", .driver_data = (kernel_ulong_t)&pmbus_info_one },
-	{ .name = "tps544b25", .driver_data = (kernel_ulong_t)&pmbus_info_one },
-	{ .name = "tps544c20", .driver_data = (kernel_ulong_t)&pmbus_info_one },
-	{ .name = "tps544c25", .driver_data = (kernel_ulong_t)&pmbus_info_one },
-	{ .name = "udt020", .driver_data = (kernel_ulong_t)&pmbus_info_one },
+	{
+		.name = "adp4000",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one,
+	}, {
+		.name = "bmr310",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one_status,
+	}, {
+		.name = "bmr316",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one,
+	}, {
+		.name = "bmr321",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one,
+	}, {
+		.name = "bmr350",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one,
+	}, {
+		.name = "bmr351",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one,
+	}, {
+		.name = "bmr453",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one,
+	}, {
+		.name = "bmr454",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one,
+	}, {
+		.name = "bmr456",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one,
+	}, {
+		.name = "bmr457",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one,
+	}, {
+		.name = "bmr458",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one_status,
+	}, {
+		.name = "bmr480",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one_status,
+	}, {
+		.name = "bmr490",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one_status,
+	}, {
+		.name = "bmr491",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one_status,
+	}, {
+		.name = "bmr492",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one,
+	}, {
+		.name = "dps460",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one_skip,
+	}, {
+		.name = "dps650ab",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one_skip,
+	}, {
+		.name = "dps800",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one_skip,
+	}, {
+		.name = "max20796",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one,
+	}, {
+		.name = "mdt040",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one,
+	}, {
+		.name = "ncp4200",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one,
+	}, {
+		.name = "ncp4208",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one,
+	}, {
+		.name = "pdt003",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one,
+	}, {
+		.name = "pdt006",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one,
+	}, {
+		.name = "pdt012",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one,
+	}, {
+		.name = "pmbus",
+		.driver_data = (kernel_ulong_t)&pmbus_info_zero,
+	}, {
+		.name = "sgd009",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one_skip,
+	}, {
+		.name = "tps40400",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one,
+	}, {
+		.name = "tps544b20",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one,
+	}, {
+		.name = "tps544b25",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one,
+	}, {
+		.name = "tps544c20",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one,
+	}, {
+		.name = "tps544c25",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one,
+	}, {
+		.name = "udt020",
+		.driver_data = (kernel_ulong_t)&pmbus_info_one,
+	},
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, pmbus_id);
 
 /* This is the driver that will be inserted */
diff --git a/drivers/hwmon/pmbus/pxe1610.c b/drivers/hwmon/pmbus/pxe1610.c
index 6c1d362661ad..157598403b36 100644
--- a/drivers/hwmon/pmbus/pxe1610.c
+++ b/drivers/hwmon/pmbus/pxe1610.c
@@ -135,7 +135,6 @@ static const struct i2c_device_id pxe1610_id[] = {
 	{ .name = "pxm1310" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, pxe1610_id);
 
 static struct i2c_driver pxe1610_driver = {
diff --git a/drivers/hwmon/pmbus/q54sj108a2.c b/drivers/hwmon/pmbus/q54sj108a2.c
index 91814d666dcb..25bb83ead9e8 100644
--- a/drivers/hwmon/pmbus/q54sj108a2.c
+++ b/drivers/hwmon/pmbus/q54sj108a2.c
@@ -276,12 +276,18 @@ static const struct file_operations q54sj108a2_fops = {
 };
 
 static const struct i2c_device_id q54sj108a2_id[] = {
-	{ .name = "q54sj108a2", .driver_data = q54sj108a2 },
-	{ .name = "q54sn120a1", .driver_data = q54sj108a2 },
-	{ .name = "q54sw120a7", .driver_data = q54sj108a2 },
+	{
+		.name = "q54sj108a2",
+		.driver_data = q54sj108a2,
+	}, {
+		.name = "q54sn120a1",
+		.driver_data = q54sj108a2,
+	}, {
+		.name = "q54sw120a7",
+		.driver_data = q54sj108a2,
+	},
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, q54sj108a2_id);
 
 static int q54sj108a2_probe(struct i2c_client *client)
@@ -421,10 +427,17 @@ static int q54sj108a2_probe(struct i2c_client *client)
 }
 
 static const struct of_device_id q54sj108a2_of_match[] = {
-	{ .compatible = "delta,q54sj108a2", .data = (void *)q54sj108a2 },
-	{ .compatible = "delta,q54sn120a1", .data = (void *)q54sj108a2 },
-	{ .compatible = "delta,q54sw120a7", .data = (void *)q54sj108a2 },
-	{ },
+	{
+		.compatible = "delta,q54sj108a2",
+		.data = (void *)q54sj108a2,
+	}, {
+		.compatible = "delta,q54sn120a1",
+		.data = (void *)q54sj108a2,
+	}, {
+		.compatible = "delta,q54sw120a7",
+		.data = (void *)q54sj108a2,
+	},
+	{ }
 };
 
 MODULE_DEVICE_TABLE(of, q54sj108a2_of_match);
diff --git a/drivers/hwmon/pmbus/sq24860.c b/drivers/hwmon/pmbus/sq24860.c
index 7bbf312b1dd6..04a3fdf6586b 100644
--- a/drivers/hwmon/pmbus/sq24860.c
+++ b/drivers/hwmon/pmbus/sq24860.c
@@ -384,13 +384,13 @@ static const struct pmbus_driver_info sq24860_base_info = {
 
 static const struct i2c_device_id sq24860_i2c_id[] = {
 	{ .name = "sq24860" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(i2c, sq24860_i2c_id);
 
 static const struct of_device_id sq24860_of_match[] = {
 	{ .compatible = "silergy,sq24860" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, sq24860_of_match);
 
diff --git a/drivers/hwmon/pmbus/stef48h28.c b/drivers/hwmon/pmbus/stef48h28.c
index 59e2c82874d5..13eee030222d 100644
--- a/drivers/hwmon/pmbus/stef48h28.c
+++ b/drivers/hwmon/pmbus/stef48h28.c
@@ -53,8 +53,8 @@ static const struct i2c_device_id stef48h28_id[] = {
 MODULE_DEVICE_TABLE(i2c, stef48h28_id);
 
 static const struct of_device_id stef48h28_of_match[] = {
-	{.compatible = "st,stef48h28"},
-	{}
+	{ .compatible = "st,stef48h28" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, stef48h28_of_match);
 
diff --git a/drivers/hwmon/pmbus/tda38640.c b/drivers/hwmon/pmbus/tda38640.c
index ebe501424849..8146bd538829 100644
--- a/drivers/hwmon/pmbus/tda38640.c
+++ b/drivers/hwmon/pmbus/tda38640.c
@@ -201,8 +201,8 @@ static const struct i2c_device_id tda38640_id[] = {
 MODULE_DEVICE_TABLE(i2c, tda38640_id);
 
 static const struct of_device_id tda38640_of_match[] = {
-	{ .compatible = "infineon,tda38640"},
-	{ },
+	{ .compatible = "infineon,tda38640" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tda38640_of_match);
 
diff --git a/drivers/hwmon/pmbus/tda38740.c b/drivers/hwmon/pmbus/tda38740.c
index 067de07ba9fb..466b837e9e15 100644
--- a/drivers/hwmon/pmbus/tda38740.c
+++ b/drivers/hwmon/pmbus/tda38740.c
@@ -35,16 +35,16 @@ static int tda38740_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id tda38740_id[] = {
-	{ .name = "tda38725"},
-	{ .name = "tda38740"},
-	{}
+	{ .name = "tda38725" },
+	{ .name = "tda38740" },
+	{ }
 };
 MODULE_DEVICE_TABLE(i2c, tda38740_id);
 
 static const struct of_device_id tda38740_of_match[] = {
-	{ .compatible = "infineon,tda38725"},
-	{ .compatible = "infineon,tda38740"},
-	{}
+	{ .compatible = "infineon,tda38725" },
+	{ .compatible = "infineon,tda38740" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tda38740_of_match);
 
diff --git a/drivers/hwmon/pmbus/tps25990.c b/drivers/hwmon/pmbus/tps25990.c
index a4ee30c07e88..09422eeb672f 100644
--- a/drivers/hwmon/pmbus/tps25990.c
+++ b/drivers/hwmon/pmbus/tps25990.c
@@ -497,16 +497,26 @@ static const struct pmbus_driver_info tps25990_base_info[] = {
 };
 
 static const struct i2c_device_id tps25990_i2c_id[] = {
-	{ .name = "tps1689", .driver_data = tps1689 },
-	{ .name = "tps25990", .driver_data = tps25990 },
-	{}
+	{
+		.name = "tps1689",
+		.driver_data = tps1689,
+	}, {
+		.name = "tps25990",
+		.driver_data = tps25990,
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(i2c, tps25990_i2c_id);
 
 static const struct of_device_id tps25990_of_match[] = {
-	{ .compatible = "ti,tps1689", .data = (void *)tps1689 },
-	{ .compatible = "ti,tps25990", .data = (void *)tps25990 },
-	{}
+	{
+		.compatible = "ti,tps1689",
+		.data = (void *)tps1689,
+	}, {
+		.compatible = "ti,tps25990",
+		.data = (void *)tps25990,
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tps25990_of_match);
 
diff --git a/drivers/hwmon/pmbus/tps40422.c b/drivers/hwmon/pmbus/tps40422.c
index f7be075dc707..5508530f4066 100644
--- a/drivers/hwmon/pmbus/tps40422.c
+++ b/drivers/hwmon/pmbus/tps40422.c
@@ -34,7 +34,6 @@ static const struct i2c_device_id tps40422_id[] = {
 	{ .name = "tps40422" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, tps40422_id);
 
 /* This is the driver that will be inserted */
diff --git a/drivers/hwmon/pmbus/tps53679.c b/drivers/hwmon/pmbus/tps53679.c
index 476c260df6c4..bbb9899deb39 100644
--- a/drivers/hwmon/pmbus/tps53679.c
+++ b/drivers/hwmon/pmbus/tps53679.c
@@ -417,34 +417,77 @@ static int tps53679_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id tps53679_id[] = {
-	{ .name = "bmr474", .driver_data = tps53676 },
-	{ .name = "tps53622", .driver_data = tps53622 },
-	{ .name = "tps53647", .driver_data = tps53647 },
-	{ .name = "tps53659", .driver_data = tps53659 },
-	{ .name = "tps53667", .driver_data = tps53667 },
-	{ .name = "tps53676", .driver_data = tps53676 },
-	{ .name = "tps53679", .driver_data = tps53679 },
-	{ .name = "tps53681", .driver_data = tps53681 },
-	{ .name = "tps53685", .driver_data = tps53685 },
-	{ .name = "tps53688", .driver_data = tps53688 },
-	{ .name = "tps536c7", .driver_data = tps536c7 },
+	{
+		.name = "bmr474",
+		.driver_data = tps53676,
+	}, {
+		.name = "tps53622",
+		.driver_data = tps53622,
+	}, {
+		.name = "tps53647",
+		.driver_data = tps53647,
+	}, {
+		.name = "tps53659",
+		.driver_data = tps53659,
+	}, {
+		.name = "tps53667",
+		.driver_data = tps53667,
+	}, {
+		.name = "tps53676",
+		.driver_data = tps53676,
+	}, {
+		.name = "tps53679",
+		.driver_data = tps53679,
+	}, {
+		.name = "tps53681",
+		.driver_data = tps53681,
+	}, {
+		.name = "tps53685",
+		.driver_data = tps53685,
+	}, {
+		.name = "tps53688",
+		.driver_data = tps53688,
+	}, {
+		.name = "tps536c7",
+		.driver_data = tps536c7,
+	},
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, tps53679_id);
 
 static const struct of_device_id tps53679_of_match[] = {
-	{.compatible = "ti,tps53622", .data = (void *)tps53622},
-	{.compatible = "ti,tps53647", .data = (void *)tps53647},
-	{.compatible = "ti,tps53659", .data = (void *)tps53659},
-	{.compatible = "ti,tps53667", .data = (void *)tps53667},
-	{.compatible = "ti,tps53676", .data = (void *)tps53676},
-	{.compatible = "ti,tps53679", .data = (void *)tps53679},
-	{.compatible = "ti,tps53681", .data = (void *)tps53681},
-	{.compatible = "ti,tps53685", .data = (void *)tps53685},
-	{.compatible = "ti,tps53688", .data = (void *)tps53688},
-	{.compatible = "ti,tps536c7", .data = (void *)tps536c7},
-	{}
+	{
+		.compatible = "ti,tps53622",
+		.data = (void *)tps53622,
+	}, {
+		.compatible = "ti,tps53647",
+		.data = (void *)tps53647,
+	}, {
+		.compatible = "ti,tps53659",
+		.data = (void *)tps53659,
+	}, {
+		.compatible = "ti,tps53667",
+		.data = (void *)tps53667,
+	}, {
+		.compatible = "ti,tps53676",
+		.data = (void *)tps53676,
+	}, {
+		.compatible = "ti,tps53679",
+		.data = (void *)tps53679,
+	}, {
+		.compatible = "ti,tps53681",
+		.data = (void *)tps53681,
+	}, {
+		.compatible = "ti,tps53685",
+		.data = (void *)tps53685,
+	}, {
+		.compatible = "ti,tps53688",
+		.data = (void *)tps53688,
+	}, {
+		.compatible = "ti,tps536c7",
+		.data = (void *)tps536c7,
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tps53679_of_match);
 
diff --git a/drivers/hwmon/pmbus/tps546d24.c b/drivers/hwmon/pmbus/tps546d24.c
index 6ae18b88823d..3e6ff6ed4bba 100644
--- a/drivers/hwmon/pmbus/tps546d24.c
+++ b/drivers/hwmon/pmbus/tps546d24.c
@@ -48,8 +48,8 @@ static const struct i2c_device_id tps546d24_id[] = {
 MODULE_DEVICE_TABLE(i2c, tps546d24_id);
 
 static const struct of_device_id tps546d24_of_match[] = {
-	{.compatible = "ti,tps546d24"},
-	{}
+	{ .compatible = "ti,tps546d24" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tps546d24_of_match);
 
diff --git a/drivers/hwmon/pmbus/ucd9000.c b/drivers/hwmon/pmbus/ucd9000.c
index b8650f76db75..d02427e473ab 100644
--- a/drivers/hwmon/pmbus/ucd9000.c
+++ b/drivers/hwmon/pmbus/ucd9000.c
@@ -146,13 +146,28 @@ static int ucd9000_read_byte_data(struct i2c_client *client, int page, int reg)
 }
 
 static const struct i2c_device_id ucd9000_id[] = {
-	{ .name = "ucd9000", .driver_data = ucd9000 },
-	{ .name = "ucd90120", .driver_data = ucd90120 },
-	{ .name = "ucd90124", .driver_data = ucd90124 },
-	{ .name = "ucd90160", .driver_data = ucd90160 },
-	{ .name = "ucd90320", .driver_data = ucd90320 },
-	{ .name = "ucd9090", .driver_data = ucd9090 },
-	{ .name = "ucd90910", .driver_data = ucd90910 },
+	{
+		.name = "ucd9000",
+		.driver_data = ucd9000,
+	}, {
+		.name = "ucd90120",
+		.driver_data = ucd90120,
+	}, {
+		.name = "ucd90124",
+		.driver_data = ucd90124,
+	}, {
+		.name = "ucd90160",
+		.driver_data = ucd90160,
+	}, {
+		.name = "ucd90320",
+		.driver_data = ucd90320,
+	}, {
+		.name = "ucd9090",
+		.driver_data = ucd9090,
+	}, {
+		.name = "ucd90910",
+		.driver_data = ucd90910,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, ucd9000_id);
@@ -160,33 +175,33 @@ MODULE_DEVICE_TABLE(i2c, ucd9000_id);
 static const struct of_device_id ucd9000_of_match[] = {
 	{
 		.compatible = "ti,ucd9000",
-		.data = (void *)ucd9000
+		.data = (void *)ucd9000,
 	},
 	{
 		.compatible = "ti,ucd90120",
-		.data = (void *)ucd90120
+		.data = (void *)ucd90120,
 	},
 	{
 		.compatible = "ti,ucd90124",
-		.data = (void *)ucd90124
+		.data = (void *)ucd90124,
 	},
 	{
 		.compatible = "ti,ucd90160",
-		.data = (void *)ucd90160
+		.data = (void *)ucd90160,
 	},
 	{
 		.compatible = "ti,ucd90320",
-		.data = (void *)ucd90320
+		.data = (void *)ucd90320,
 	},
 	{
 		.compatible = "ti,ucd9090",
-		.data = (void *)ucd9090
+		.data = (void *)ucd9090,
 	},
 	{
 		.compatible = "ti,ucd90910",
-		.data = (void *)ucd90910
+		.data = (void *)ucd90910,
 	},
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ucd9000_of_match);
 
diff --git a/drivers/hwmon/pmbus/ucd9200.c b/drivers/hwmon/pmbus/ucd9200.c
index c2a5f9321264..5f248ce2798e 100644
--- a/drivers/hwmon/pmbus/ucd9200.c
+++ b/drivers/hwmon/pmbus/ucd9200.c
@@ -22,14 +22,31 @@ enum chips { ucd9200, ucd9220, ucd9222, ucd9224, ucd9240, ucd9244, ucd9246,
 	     ucd9248 };
 
 static const struct i2c_device_id ucd9200_id[] = {
-	{ .name = "ucd9200", .driver_data = ucd9200 },
-	{ .name = "ucd9220", .driver_data = ucd9220 },
-	{ .name = "ucd9222", .driver_data = ucd9222 },
-	{ .name = "ucd9224", .driver_data = ucd9224 },
-	{ .name = "ucd9240", .driver_data = ucd9240 },
-	{ .name = "ucd9244", .driver_data = ucd9244 },
-	{ .name = "ucd9246", .driver_data = ucd9246 },
-	{ .name = "ucd9248", .driver_data = ucd9248 },
+	{
+		.name = "ucd9200",
+		.driver_data = ucd9200,
+	}, {
+		.name = "ucd9220",
+		.driver_data = ucd9220,
+	}, {
+		.name = "ucd9222",
+		.driver_data = ucd9222,
+	}, {
+		.name = "ucd9224",
+		.driver_data = ucd9224,
+	}, {
+		.name = "ucd9240",
+		.driver_data = ucd9240,
+	}, {
+		.name = "ucd9244",
+		.driver_data = ucd9244,
+	}, {
+		.name = "ucd9246",
+		.driver_data = ucd9246,
+	}, {
+		.name = "ucd9248",
+		.driver_data = ucd9248,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, ucd9200_id);
@@ -37,37 +54,37 @@ MODULE_DEVICE_TABLE(i2c, ucd9200_id);
 static const struct of_device_id ucd9200_of_match[] = {
 	{
 		.compatible = "ti,cd9200",
-		.data = (void *)ucd9200
+		.data = (void *)ucd9200,
 	},
 	{
 		.compatible = "ti,cd9220",
-		.data = (void *)ucd9220
+		.data = (void *)ucd9220,
 	},
 	{
 		.compatible = "ti,cd9222",
-		.data = (void *)ucd9222
+		.data = (void *)ucd9222,
 	},
 	{
 		.compatible = "ti,cd9224",
-		.data = (void *)ucd9224
+		.data = (void *)ucd9224,
 	},
 	{
 		.compatible = "ti,cd9240",
-		.data = (void *)ucd9240
+		.data = (void *)ucd9240,
 	},
 	{
 		.compatible = "ti,cd9244",
-		.data = (void *)ucd9244
+		.data = (void *)ucd9244,
 	},
 	{
 		.compatible = "ti,cd9246",
-		.data = (void *)ucd9246
+		.data = (void *)ucd9246,
 	},
 	{
 		.compatible = "ti,cd9248",
-		.data = (void *)ucd9248
+		.data = (void *)ucd9248,
 	},
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, ucd9200_of_match);
 
diff --git a/drivers/hwmon/pmbus/vt7505.c b/drivers/hwmon/pmbus/vt7505.c
index d0aa964141aa..55b8c05d7d36 100644
--- a/drivers/hwmon/pmbus/vt7505.c
+++ b/drivers/hwmon/pmbus/vt7505.c
@@ -256,17 +256,31 @@ static int vt7505_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id vt7505_id[] = {
-	{ .name = "max16545", .driver_data = (kernel_ulong_t)&max16545_data },
-	{ .name = "max16550", .driver_data = (kernel_ulong_t)&max16550_data },
-	{ .name = "vt7505", .driver_data = (kernel_ulong_t)&vt7505_data },
+	{
+		.name = "max16545",
+		.driver_data = (kernel_ulong_t)&max16545_data,
+	}, {
+		.name = "max16550",
+		.driver_data = (kernel_ulong_t)&max16550_data,
+	}, {
+		.name = "vt7505",
+		.driver_data = (kernel_ulong_t)&vt7505_data,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, vt7505_id);
 
 static const struct of_device_id vt7505_of_match[] = {
-	{ .compatible = "adi,max16545", .data = &max16545_data },
-	{ .compatible = "adi,max16550", .data = &max16550_data },
-	{ .compatible = "adi,vt7505", .data = &vt7505_data },
+	{
+		.compatible = "adi,max16545",
+		.data = &max16545_data,
+	}, {
+		.compatible = "adi,max16550",
+		.data = &max16550_data,
+	}, {
+		.compatible = "adi,vt7505",
+		.data = &vt7505_data,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(of, vt7505_of_match);
diff --git a/drivers/hwmon/pmbus/xdp710.c b/drivers/hwmon/pmbus/xdp710.c
index f10e25109191..0f0a9a9d50e2 100644
--- a/drivers/hwmon/pmbus/xdp710.c
+++ b/drivers/hwmon/pmbus/xdp710.c
@@ -100,7 +100,7 @@ static int xdp710_probe(struct i2c_client *client)
 
 static const struct of_device_id xdp710_of_match[] = {
 	{ .compatible = "infineon,xdp710" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, xdp710_of_match);
 
diff --git a/drivers/hwmon/pmbus/xdp720.c b/drivers/hwmon/pmbus/xdp720.c
index 71f4d066cab2..bb9c074c4da9 100644
--- a/drivers/hwmon/pmbus/xdp720.c
+++ b/drivers/hwmon/pmbus/xdp720.c
@@ -130,15 +130,25 @@ static int xdp720_probe(struct i2c_client *client)
 }
 
 static const struct of_device_id xdp720_of_match[] = {
-	{ .compatible = "infineon,xdp720", .data = (void *)CHIP_XDP720 },
-	{ .compatible = "infineon,xdp730", .data = (void *)CHIP_XDP730 },
-	{}
+	{
+		.compatible = "infineon,xdp720",
+		.data = (void *)CHIP_XDP720,
+	}, {
+		.compatible = "infineon,xdp730",
+		.data = (void *)CHIP_XDP730,
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, xdp720_of_match);
 
 static const struct i2c_device_id xdp720_id[] = {
-	{ .name = "xdp720", .driver_data = CHIP_XDP720 },
-	{ .name = "xdp730", .driver_data = CHIP_XDP730 },
+	{
+		.name = "xdp720",
+		.driver_data = CHIP_XDP720,
+	}, {
+		.name = "xdp730",
+		.driver_data = CHIP_XDP730,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, xdp720_id);
diff --git a/drivers/hwmon/pmbus/xdpe12284.c b/drivers/hwmon/pmbus/xdpe12284.c
index b29e60915bed..bc64bc9f681a 100644
--- a/drivers/hwmon/pmbus/xdpe12284.c
+++ b/drivers/hwmon/pmbus/xdpe12284.c
@@ -169,14 +169,13 @@ static const struct i2c_device_id xdpe122_id[] = {
 	{ .name = "xdpe12284" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, xdpe122_id);
 
 static const struct of_device_id xdpe122_of_match[] = {
-	{.compatible = "infineon,xdpe11280"},
-	{.compatible = "infineon,xdpe12254"},
-	{.compatible = "infineon,xdpe12284"},
-	{}
+	{ .compatible = "infineon,xdpe11280" },
+	{ .compatible = "infineon,xdpe12254" },
+	{ .compatible = "infineon,xdpe12284" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, xdpe122_of_match);
 
diff --git a/drivers/hwmon/pmbus/xdpe152c4.c b/drivers/hwmon/pmbus/xdpe152c4.c
index 69579a8b10fe..2f58390bd323 100644
--- a/drivers/hwmon/pmbus/xdpe152c4.c
+++ b/drivers/hwmon/pmbus/xdpe152c4.c
@@ -48,13 +48,12 @@ static const struct i2c_device_id xdpe152_id[] = {
 	{ .name = "xdpe15284" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, xdpe152_id);
 
 static const struct of_device_id xdpe152_of_match[] = {
-	{.compatible = "infineon,xdpe152c4"},
-	{.compatible = "infineon,xdpe15284"},
-	{}
+	{ .compatible = "infineon,xdpe152c4" },
+	{ .compatible = "infineon,xdpe15284" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, xdpe152_of_match);
 
diff --git a/drivers/hwmon/pmbus/xdpe1a2g7b.c b/drivers/hwmon/pmbus/xdpe1a2g7b.c
index cbf99b17d645..f4399761f7fc 100644
--- a/drivers/hwmon/pmbus/xdpe1a2g7b.c
+++ b/drivers/hwmon/pmbus/xdpe1a2g7b.c
@@ -103,14 +103,13 @@ static const struct i2c_device_id xdpe1a2g7b_id[] = {
 	{ .name = "xdpe1a2g7c" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, xdpe1a2g7b_id);
 
 static const struct of_device_id xdpe1a2g7b_of_match[] = {
 	{ .compatible = "infineon,xdpe1a2g5b" },
 	{ .compatible = "infineon,xdpe1a2g7b" },
 	{ .compatible = "infineon,xdpe1a2g7c" },
-	{}
+	{ }
 };
 
 MODULE_DEVICE_TABLE(of, xdpe1a2g7b_of_match);
diff --git a/drivers/hwmon/pmbus/zl6100.c b/drivers/hwmon/pmbus/zl6100.c
index 39773c899eb9..a4b0d9be32f4 100644
--- a/drivers/hwmon/pmbus/zl6100.c
+++ b/drivers/hwmon/pmbus/zl6100.c
@@ -250,28 +250,73 @@ static int zl6100_write_word_data(struct i2c_client *client, int page, int reg,
 }
 
 static const struct i2c_device_id zl6100_id[] = {
-	{ .name = "bmr450", .driver_data = zl2005 },
-	{ .name = "bmr451", .driver_data = zl2005 },
-	{ .name = "bmr462", .driver_data = zl2008 },
-	{ .name = "bmr463", .driver_data = zl2008 },
-	{ .name = "bmr464", .driver_data = zl2008 },
-	{ .name = "bmr465", .driver_data = zls4009 },
-	{ .name = "bmr466", .driver_data = zls1003 },
-	{ .name = "bmr467", .driver_data = zls4009 },
-	{ .name = "bmr469", .driver_data = zl8802 },
-	{ .name = "zl2004", .driver_data = zl2004 },
-	{ .name = "zl2005", .driver_data = zl2005 },
-	{ .name = "zl2006", .driver_data = zl2006 },
-	{ .name = "zl2008", .driver_data = zl2008 },
-	{ .name = "zl2105", .driver_data = zl2105 },
-	{ .name = "zl2106", .driver_data = zl2106 },
-	{ .name = "zl6100", .driver_data = zl6100 },
-	{ .name = "zl6105", .driver_data = zl6105 },
-	{ .name = "zl8802", .driver_data = zl8802 },
-	{ .name = "zl9101", .driver_data = zl9101 },
-	{ .name = "zl9117", .driver_data = zl9117 },
-	{ .name = "zls1003", .driver_data = zls1003 },
-	{ .name = "zls4009", .driver_data = zls4009 },
+	{
+		.name = "bmr450",
+		.driver_data = zl2005,
+	}, {
+		.name = "bmr451",
+		.driver_data = zl2005,
+	}, {
+		.name = "bmr462",
+		.driver_data = zl2008,
+	}, {
+		.name = "bmr463",
+		.driver_data = zl2008,
+	}, {
+		.name = "bmr464",
+		.driver_data = zl2008,
+	}, {
+		.name = "bmr465",
+		.driver_data = zls4009,
+	}, {
+		.name = "bmr466",
+		.driver_data = zls1003,
+	}, {
+		.name = "bmr467",
+		.driver_data = zls4009,
+	}, {
+		.name = "bmr469",
+		.driver_data = zl8802,
+	}, {
+		.name = "zl2004",
+		.driver_data = zl2004,
+	}, {
+		.name = "zl2005",
+		.driver_data = zl2005,
+	}, {
+		.name = "zl2006",
+		.driver_data = zl2006,
+	}, {
+		.name = "zl2008",
+		.driver_data = zl2008,
+	}, {
+		.name = "zl2105",
+		.driver_data = zl2105,
+	}, {
+		.name = "zl2106",
+		.driver_data = zl2106,
+	}, {
+		.name = "zl6100",
+		.driver_data = zl6100,
+	}, {
+		.name = "zl6105",
+		.driver_data = zl6105,
+	}, {
+		.name = "zl8802",
+		.driver_data = zl8802,
+	}, {
+		.name = "zl9101",
+		.driver_data = zl9101,
+	}, {
+		.name = "zl9117",
+		.driver_data = zl9117,
+	}, {
+		.name = "zls1003",
+		.driver_data = zls1003,
+	}, {
+		.name = "zls4009",
+		.driver_data = zls4009,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, zl6100_id);
diff --git a/drivers/hwmon/powerz.c b/drivers/hwmon/powerz.c
index 5442408f6e8d..e05166619702 100644
--- a/drivers/hwmon/powerz.c
+++ b/drivers/hwmon/powerz.c
@@ -266,7 +266,6 @@ static const struct usb_device_id powerz_id_table[] = {
 	{ USB_DEVICE_INTERFACE_NUMBER(0x5FC9, 0x0063, 0x00) },	/* ChargerLAB POWER-Z KM003C */
 	{ }
 };
-
 MODULE_DEVICE_TABLE(usb, powerz_id_table);
 
 static struct usb_driver powerz_driver = {
diff --git a/drivers/hwmon/powr1220.c b/drivers/hwmon/powr1220.c
index 0813055ed036..62f70d97974b 100644
--- a/drivers/hwmon/powr1220.c
+++ b/drivers/hwmon/powr1220.c
@@ -306,11 +306,15 @@ static int powr1220_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id powr1220_ids[] = {
-	{ .name = "powr1014", .driver_data = powr1014 },
-	{ .name = "powr1220", .driver_data = powr1220 },
+	{
+		.name = "powr1014",
+		.driver_data = powr1014,
+	}, {
+		.name = "powr1220",
+		.driver_data = powr1220,
+	},
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, powr1220_ids);
 
 static struct i2c_driver powr1220_driver = {
diff --git a/drivers/hwmon/prom21-xhci.c b/drivers/hwmon/prom21-xhci.c
index 846aac4eb73e..b5a4fb53427f 100644
--- a/drivers/hwmon/prom21-xhci.c
+++ b/drivers/hwmon/prom21-xhci.c
@@ -222,7 +222,7 @@ static void prom21_xhci_remove(struct auxiliary_device *auxdev)
 
 static const struct auxiliary_device_id prom21_xhci_id_table[] = {
 	{ .name = "xhci_pci_prom21.hwmon" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(auxiliary, prom21_xhci_id_table);
 
diff --git a/drivers/hwmon/pt5161l.c b/drivers/hwmon/pt5161l.c
index 51a8f4bba39f..f6f77f821cb1 100644
--- a/drivers/hwmon/pt5161l.c
+++ b/drivers/hwmon/pt5161l.c
@@ -605,7 +605,7 @@ static int pt5161l_probe(struct i2c_client *client)
 
 static const struct of_device_id pt5161l_of_match[] = {
 	{ .compatible = "asteralabs,pt5161l" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, pt5161l_of_match);
 
diff --git a/drivers/hwmon/pwm-fan.c b/drivers/hwmon/pwm-fan.c
index f21150a56625..16ce528b998c 100644
--- a/drivers/hwmon/pwm-fan.c
+++ b/drivers/hwmon/pwm-fan.c
@@ -728,8 +728,8 @@ static int pwm_fan_resume(struct device *dev)
 static DEFINE_SIMPLE_DEV_PM_OPS(pwm_fan_pm, pwm_fan_suspend, pwm_fan_resume);
 
 static const struct of_device_id of_pwm_fan_match[] = {
-	{ .compatible = "pwm-fan", },
-	{},
+	{ .compatible = "pwm-fan" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, of_pwm_fan_match);
 
diff --git a/drivers/hwmon/scmi-hwmon.c b/drivers/hwmon/scmi-hwmon.c
index f4937dca354c..611453185a33 100644
--- a/drivers/hwmon/scmi-hwmon.c
+++ b/drivers/hwmon/scmi-hwmon.c
@@ -374,7 +374,7 @@ static const struct scmi_device_id scmi_id_table[] = {
 		.protocol_id = SCMI_PROTOCOL_SENSOR,
 		.name = "hwmon",
 	},
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(scmi, scmi_id_table);
 
diff --git a/drivers/hwmon/scpi-hwmon.c b/drivers/hwmon/scpi-hwmon.c
index 2358580a6c3c..bd5c43e2af84 100644
--- a/drivers/hwmon/scpi-hwmon.c
+++ b/drivers/hwmon/scpi-hwmon.c
@@ -126,9 +126,14 @@ static const struct thermal_zone_device_ops scpi_sensor_ops = {
 };
 
 static const struct of_device_id scpi_of_match[] = {
-	{.compatible = "arm,scpi-sensors", .data = &scpi_scale},
-	{.compatible = "amlogic,meson-gxbb-scpi-sensors", .data = &gxbb_scpi_scale},
-	{},
+	{
+		.compatible = "arm,scpi-sensors",
+		.data = &scpi_scale,
+	}, {
+		.compatible = "amlogic,meson-gxbb-scpi-sensors",
+		.data = &gxbb_scpi_scale,
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, scpi_of_match);
 
diff --git a/drivers/hwmon/sg2042-mcu.c b/drivers/hwmon/sg2042-mcu.c
index 61408e14fb14..bc38934b6288 100644
--- a/drivers/hwmon/sg2042-mcu.c
+++ b/drivers/hwmon/sg2042-mcu.c
@@ -340,7 +340,7 @@ MODULE_DEVICE_TABLE(i2c, sg2042_mcu_id);
 
 static const struct of_device_id sg2042_mcu_of_id[] = {
 	{ .compatible = "sophgo,sg2042-hwmon-mcu" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, sg2042_mcu_of_id);
 
diff --git a/drivers/hwmon/sht15.c b/drivers/hwmon/sht15.c
index eb8d5f70c6b1..70470655574e 100644
--- a/drivers/hwmon/sht15.c
+++ b/drivers/hwmon/sht15.c
@@ -909,7 +909,7 @@ static int sht15_invalidate_voltage(struct notifier_block *nb,
 #ifdef CONFIG_OF
 static const struct of_device_id sht15_dt_match[] = {
 	{ .compatible = "sensirion,sht15" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, sht15_dt_match);
 #endif
diff --git a/drivers/hwmon/sht3x.c b/drivers/hwmon/sht3x.c
index 68ab1cf1e731..8d000260567c 100644
--- a/drivers/hwmon/sht3x.c
+++ b/drivers/hwmon/sht3x.c
@@ -936,17 +936,28 @@ static int sht3x_probe(struct i2c_client *client)
 
 /* device ID table */
 static const struct i2c_device_id sht3x_ids[] = {
-	{ .name = "sht3x", .driver_data = sht3x },
-	{ .name = "sts3x", .driver_data = sts3x },
-	{ .name = "sht85", .driver_data = sht3x },
+	{
+		.name = "sht3x",
+		.driver_data = sht3x,
+	}, {
+		.name = "sts3x",
+		.driver_data = sts3x,
+	}, {
+		.name = "sht85",
+		.driver_data = sht3x,
+	},
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, sht3x_ids);
 
 static const struct of_device_id sht3x_of_match[] = {
-	{ .compatible = "sensirion,sht30", .data = (void *)(uintptr_t)sht3x },
-	{ .compatible = "sensirion,sts30", .data = (void *)(uintptr_t)sts3x },
+	{
+		.compatible = "sensirion,sht30",
+		.data = (void *)(uintptr_t)sht3x,
+	}, {
+		.compatible = "sensirion,sts30",
+		.data = (void *)(uintptr_t)sts3x,
+	},
 	{ }
 };
 
diff --git a/drivers/hwmon/sht4x.c b/drivers/hwmon/sht4x.c
index 6960e08898f4..5c4642fcf912 100644
--- a/drivers/hwmon/sht4x.c
+++ b/drivers/hwmon/sht4x.c
@@ -462,15 +462,25 @@ static int sht4x_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id sht4x_id[] = {
-	{ .name = "sht4x", .driver_data = sht4x },
-	{ .name = "sts4x", .driver_data = sts4x },
+	{
+		.name = "sht4x",
+		.driver_data = sht4x,
+	}, {
+		.name = "sts4x",
+		.driver_data = sts4x,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, sht4x_id);
 
 static const struct of_device_id sht4x_of_match[] = {
-	{ .compatible = "sensirion,sht4x", .data = (void *)sht4x },
-	{ .compatible = "sensirion,sts40", .data = (void *)sts4x },
+	{
+		.compatible = "sensirion,sht4x",
+		.data = (void *)sht4x,
+	}, {
+		.compatible = "sensirion,sts40",
+		.data = (void *)sts4x,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(of, sht4x_of_match);
diff --git a/drivers/hwmon/shtc1.c b/drivers/hwmon/shtc1.c
index b68431d9b24c..39c3eb3e8b64 100644
--- a/drivers/hwmon/shtc1.c
+++ b/drivers/hwmon/shtc1.c
@@ -251,9 +251,16 @@ static int shtc1_probe(struct i2c_client *client)
 
 /* device ID table */
 static const struct i2c_device_id shtc1_id[] = {
-	{ .name = "shtc1", .driver_data = shtc1 },
-	{ .name = "shtw1", .driver_data = shtc1 },
-	{ .name = "shtc3", .driver_data = shtc3 },
+	{
+		.name = "shtc1",
+		.driver_data = shtc1,
+	}, {
+		.name = "shtw1",
+		.driver_data = shtc1,
+	}, {
+		.name = "shtc3",
+		.driver_data = shtc3,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, shtc1_id);
diff --git a/drivers/hwmon/simatic-ipc-ec-sensors.c b/drivers/hwmon/simatic-ipc-ec-sensors.c
index 18970ee01e80..f86db77fd651 100644
--- a/drivers/hwmon/simatic-ipc-ec-sensors.c
+++ b/drivers/hwmon/simatic-ipc-ec-sensors.c
@@ -558,9 +558,8 @@ static int simatic_ipc_ec_probe(struct platform_device *pdev)
 static const struct acpi_device_id simatic_ipc_ec_sensors_ids[] = {
 	{ .id = SIEMENS_HWMON_HID },
 	{ .id = SIEMENS_FAN_HID },
-	{}
+	{ }
 };
-
 MODULE_DEVICE_TABLE(acpi, simatic_ipc_ec_sensors_ids);
 
 static struct platform_driver simatic_ipc_ec_sensors_driver = {
diff --git a/drivers/hwmon/sis5595.c b/drivers/hwmon/sis5595.c
index c226234a3926..bfc9ea9370ae 100644
--- a/drivers/hwmon/sis5595.c
+++ b/drivers/hwmon/sis5595.c
@@ -718,7 +718,6 @@ static const struct pci_device_id sis5595_pci_ids[] = {
 	{ PCI_DEVICE(PCI_VENDOR_ID_SI, PCI_DEVICE_ID_SI_503) },
 	{ 0, }
 };
-
 MODULE_DEVICE_TABLE(pci, sis5595_pci_ids);
 
 static int blacklist[] = {
diff --git a/drivers/hwmon/sl28cpld-hwmon.c b/drivers/hwmon/sl28cpld-hwmon.c
index 60e5884bf289..2e34da1d7d06 100644
--- a/drivers/hwmon/sl28cpld-hwmon.c
+++ b/drivers/hwmon/sl28cpld-hwmon.c
@@ -106,7 +106,7 @@ static int sl28cpld_hwmon_probe(struct platform_device *pdev)
 
 static const struct of_device_id sl28cpld_hwmon_of_match[] = {
 	{ .compatible = "kontron,sl28cpld-fan" },
-	{}
+	{ }
 };
 MODULE_DEVICE_TABLE(of, sl28cpld_hwmon_of_match);
 
diff --git a/drivers/hwmon/sparx5-temp.c b/drivers/hwmon/sparx5-temp.c
index 069e160c7a61..2549c46c4a5d 100644
--- a/drivers/hwmon/sparx5-temp.c
+++ b/drivers/hwmon/sparx5-temp.c
@@ -131,7 +131,7 @@ static int s5_temp_probe(struct platform_device *pdev)
 
 static const struct of_device_id s5_temp_match[] = {
 	{ .compatible = "microchip,sparx5-temp" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, s5_temp_match);
 
diff --git a/drivers/hwmon/spd5118.c b/drivers/hwmon/spd5118.c
index b54f9240a6ed..e17b50f721a2 100644
--- a/drivers/hwmon/spd5118.c
+++ b/drivers/hwmon/spd5118.c
@@ -716,7 +716,7 @@ static const struct i2c_device_id spd5118_i2c_id[] = {
 MODULE_DEVICE_TABLE(i2c, spd5118_i2c_id);
 
 static const struct of_device_id spd5118_of_ids[] = {
-	{ .compatible = "jedec,spd5118", },
+	{ .compatible = "jedec,spd5118" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, spd5118_of_ids);
diff --git a/drivers/hwmon/starfive-pwm-fan.c b/drivers/hwmon/starfive-pwm-fan.c
index de4d21ce78aa..659d0011f148 100644
--- a/drivers/hwmon/starfive-pwm-fan.c
+++ b/drivers/hwmon/starfive-pwm-fan.c
@@ -812,7 +812,7 @@ static DEFINE_SIMPLE_DEV_PM_OPS(starfive_pwm_fan_pm,
 				starfive_pwm_fan_resume);
 
 static const struct of_device_id starfive_pwm_fan_of_match[] = {
-	{ .compatible = "starfive,jhb100-pwm-fan", },
+	{ .compatible = "starfive,jhb100-pwm-fan" },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, starfive_pwm_fan_of_match);
diff --git a/drivers/hwmon/stts751.c b/drivers/hwmon/stts751.c
index 312dae89fbff..cdbb1570b921 100644
--- a/drivers/hwmon/stts751.c
+++ b/drivers/hwmon/stts751.c
@@ -75,10 +75,11 @@ static const struct i2c_device_id stts751_id[] = {
 	{ .name = "stts751" },
 	{ }
 };
+MODULE_DEVICE_TABLE(i2c, stts751_id);
 
 static const struct of_device_id stts751_of_match[] = {
 	{ .compatible = "st,stts751" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, stts751_of_match);
 
@@ -814,8 +815,6 @@ static int stts751_probe(struct i2c_client *client)
 	return PTR_ERR_OR_ZERO(priv->dev);
 }
 
-MODULE_DEVICE_TABLE(i2c, stts751_id);
-
 static struct i2c_driver stts751_driver = {
 	.class		= I2C_CLASS_HWMON,
 	.driver = {
diff --git a/drivers/hwmon/surface_fan.c b/drivers/hwmon/surface_fan.c
index a974c7fed998..9f93f17490be 100644
--- a/drivers/hwmon/surface_fan.c
+++ b/drivers/hwmon/surface_fan.c
@@ -173,7 +173,7 @@ static DEFINE_SIMPLE_DEV_PM_OPS(surface_fan_pm_ops, NULL, surface_fan_resume);
 
 static const struct ssam_device_id ssam_fan_match[] = {
 	{ SSAM_SDEV(FAN, SAM, 0x01, 0x01) },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(ssam, ssam_fan_match);
 
diff --git a/drivers/hwmon/surface_temp.c b/drivers/hwmon/surface_temp.c
index 8510bfa60b0d..924d88518254 100644
--- a/drivers/hwmon/surface_temp.c
+++ b/drivers/hwmon/surface_temp.c
@@ -216,7 +216,7 @@ static int ssam_temp_probe(struct ssam_device *sdev)
 
 static const struct ssam_device_id ssam_temp_match[] = {
 	{ SSAM_SDEV(TMP, SAM, 0x00, 0x02) },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(ssam, ssam_temp_match);
 
diff --git a/drivers/hwmon/tc654.c b/drivers/hwmon/tc654.c
index dea26ebe3ced..95c975149940 100644
--- a/drivers/hwmon/tc654.c
+++ b/drivers/hwmon/tc654.c
@@ -556,7 +556,6 @@ static const struct i2c_device_id tc654_id[] = {
 	{ .name = "tc655" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, tc654_id);
 
 static struct i2c_driver tc654_driver = {
diff --git a/drivers/hwmon/thmc50.c b/drivers/hwmon/thmc50.c
index 7abedc30edc0..b928584b2b1d 100644
--- a/drivers/hwmon/thmc50.c
+++ b/drivers/hwmon/thmc50.c
@@ -408,8 +408,13 @@ static int thmc50_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id thmc50_id[] = {
-	{ .name = "adm1022", .driver_data = adm1022 },
-	{ .name = "thmc50", .driver_data = thmc50 },
+	{
+		.name = "adm1022",
+		.driver_data = adm1022,
+	}, {
+		.name = "thmc50",
+		.driver_data = thmc50,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, thmc50_id);
diff --git a/drivers/hwmon/tmp102.c b/drivers/hwmon/tmp102.c
index c80ce74eb65b..f960b61eff92 100644
--- a/drivers/hwmon/tmp102.c
+++ b/drivers/hwmon/tmp102.c
@@ -404,7 +404,7 @@ MODULE_DEVICE_TABLE(i2c, tmp102_id);
 
 static const struct of_device_id tmp102_of_match[] = {
 	{ .compatible = "ti,tmp102" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tmp102_of_match);
 
diff --git a/drivers/hwmon/tmp103.c b/drivers/hwmon/tmp103.c
index f77ee2bfb0cd..186d73828619 100644
--- a/drivers/hwmon/tmp103.c
+++ b/drivers/hwmon/tmp103.c
@@ -201,7 +201,7 @@ MODULE_DEVICE_TABLE(i2c, tmp103_id);
 
 static const struct of_device_id tmp103_of_match[] = {
 	{ .compatible = "ti,tmp103" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tmp103_of_match);
 
diff --git a/drivers/hwmon/tmp108.c b/drivers/hwmon/tmp108.c
index 465438b22236..a4045003011e 100644
--- a/drivers/hwmon/tmp108.c
+++ b/drivers/hwmon/tmp108.c
@@ -532,18 +532,32 @@ static int tmp108_resume(struct device *dev)
 static DEFINE_SIMPLE_DEV_PM_OPS(tmp108_dev_pm_ops, tmp108_suspend, tmp108_resume);
 
 static const struct i2c_device_id tmp108_i2c_ids[] = {
-	{ .name = "p3t1035", .driver_data = (unsigned long)&p3t1035_data },
-	{ .name = "p3t1085", .driver_data = (unsigned long)&tmp108_data },
-	{ .name = "tmp108", .driver_data = (unsigned long)&tmp108_data },
+	{
+		.name = "p3t1035",
+		.driver_data = (unsigned long)&p3t1035_data,
+	}, {
+		.name = "p3t1085",
+		.driver_data = (unsigned long)&tmp108_data,
+	}, {
+		.name = "tmp108",
+		.driver_data = (unsigned long)&tmp108_data,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, tmp108_i2c_ids);
 
 static const struct of_device_id tmp108_of_ids[] = {
-	{ .compatible = "nxp,p3t1035", .data = &p3t1035_data },
-	{ .compatible = "nxp,p3t1085", .data = &tmp108_data },
-	{ .compatible = "ti,tmp108", .data = &tmp108_data },
-	{}
+	{
+		.compatible = "nxp,p3t1035",
+		.data = &p3t1035_data,
+	}, {
+		.compatible = "nxp,p3t1085",
+		.data = &tmp108_data,
+	}, {
+		.compatible = "ti,tmp108",
+		.data = &tmp108_data,
+	},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tmp108_of_ids);
 
diff --git a/drivers/hwmon/tmp401.c b/drivers/hwmon/tmp401.c
index 44a165512264..00a48dfdf508 100644
--- a/drivers/hwmon/tmp401.c
+++ b/drivers/hwmon/tmp401.c
@@ -90,11 +90,22 @@ static const u8 TMP432_STATUS_REG[] = {
  */
 
 static const struct i2c_device_id tmp401_id[] = {
-	{ .name = "tmp401", .driver_data = tmp401 },
-	{ .name = "tmp411", .driver_data = tmp411 },
-	{ .name = "tmp431", .driver_data = tmp431 },
-	{ .name = "tmp432", .driver_data = tmp432 },
-	{ .name = "tmp435", .driver_data = tmp435 },
+	{
+		.name = "tmp401",
+		.driver_data = tmp401,
+	}, {
+		.name = "tmp411",
+		.driver_data = tmp411,
+	}, {
+		.name = "tmp431",
+		.driver_data = tmp431,
+	}, {
+		.name = "tmp432",
+		.driver_data = tmp432,
+	}, {
+		.name = "tmp435",
+		.driver_data = tmp435,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, tmp401_id);
@@ -772,12 +783,12 @@ static int tmp401_probe(struct i2c_client *client)
 }
 
 static const struct of_device_id tmp4xx_of_match[] = {
-	{ .compatible = "ti,tmp401", },
-	{ .compatible = "ti,tmp411", },
-	{ .compatible = "ti,tmp431", },
-	{ .compatible = "ti,tmp432", },
-	{ .compatible = "ti,tmp435", },
-	{ },
+	{ .compatible = "ti,tmp401" },
+	{ .compatible = "ti,tmp411" },
+	{ .compatible = "ti,tmp431" },
+	{ .compatible = "ti,tmp432" },
+	{ .compatible = "ti,tmp435" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tmp4xx_of_match);
 
diff --git a/drivers/hwmon/tmp421.c b/drivers/hwmon/tmp421.c
index 2393cf3411bc..4437006e86a9 100644
--- a/drivers/hwmon/tmp421.c
+++ b/drivers/hwmon/tmp421.c
@@ -56,11 +56,22 @@ static const u8 TMP421_TEMP_LSB[MAX_CHANNELS]	= { 0x10, 0x11, 0x12, 0x13 };
 #define TMP442_DEVICE_ID			0x42
 
 static const struct i2c_device_id tmp421_id[] = {
-	{ .name = "tmp421", .driver_data = 2 },
-	{ .name = "tmp422", .driver_data = 3 },
-	{ .name = "tmp423", .driver_data = 4 },
-	{ .name = "tmp441", .driver_data = 2 },
-	{ .name = "tmp442", .driver_data = 3 },
+	{
+		.name = "tmp421",
+		.driver_data = 2,
+	}, {
+		.name = "tmp422",
+		.driver_data = 3,
+	}, {
+		.name = "tmp423",
+		.driver_data = 4,
+	}, {
+		.name = "tmp441",
+		.driver_data = 2,
+	}, {
+		.name = "tmp442",
+		.driver_data = 3,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, tmp421_id);
@@ -68,25 +79,25 @@ MODULE_DEVICE_TABLE(i2c, tmp421_id);
 static const struct of_device_id tmp421_of_match[] = {
 	{
 		.compatible = "ti,tmp421",
-		.data = (void *)2
+		.data = (void *)2,
 	},
 	{
 		.compatible = "ti,tmp422",
-		.data = (void *)3
+		.data = (void *)3,
 	},
 	{
 		.compatible = "ti,tmp423",
-		.data = (void *)4
+		.data = (void *)4,
 	},
 	{
 		.compatible = "ti,tmp441",
-		.data = (void *)2
+		.data = (void *)2,
 	},
 	{
 		.compatible = "ti,tmp442",
-		.data = (void *)3
+		.data = (void *)3,
 	},
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tmp421_of_match);
 
diff --git a/drivers/hwmon/tmp464.c b/drivers/hwmon/tmp464.c
index b227fef2c896..fb17754d9ff4 100644
--- a/drivers/hwmon/tmp464.c
+++ b/drivers/hwmon/tmp464.c
@@ -66,8 +66,13 @@ static const u8 TMP464_THERM2_LIMIT[MAX_CHANNELS] = {
 #define TMP468_DEVICE_ID			0x0468
 
 static const struct i2c_device_id tmp464_id[] = {
-	{ .name = "tmp464", .driver_data = TMP464_NUM_CHANNELS },
-	{ .name = "tmp468", .driver_data = TMP468_NUM_CHANNELS },
+	{
+		.name = "tmp464",
+		.driver_data = TMP464_NUM_CHANNELS,
+	}, {
+		.name = "tmp468",
+		.driver_data = TMP468_NUM_CHANNELS,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, tmp464_id);
@@ -75,13 +80,13 @@ MODULE_DEVICE_TABLE(i2c, tmp464_id);
 static const struct of_device_id tmp464_of_match[] = {
 	{
 		.compatible = "ti,tmp464",
-		.data = (void *)TMP464_NUM_CHANNELS
+		.data = (void *)TMP464_NUM_CHANNELS,
 	},
 	{
 		.compatible = "ti,tmp468",
-		.data = (void *)TMP468_NUM_CHANNELS
+		.data = (void *)TMP468_NUM_CHANNELS,
 	},
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tmp464_of_match);
 
diff --git a/drivers/hwmon/tmp513.c b/drivers/hwmon/tmp513.c
index 6059c780f192..d1521e5adbcf 100644
--- a/drivers/hwmon/tmp513.c
+++ b/drivers/hwmon/tmp513.c
@@ -618,15 +618,25 @@ static int tmp51x_init(struct tmp51x_data *data)
 }
 
 static const struct i2c_device_id tmp51x_id[] = {
-	{ .name = "tmp512", .driver_data = TMP512_MAX_CHANNELS },
-	{ .name = "tmp513", .driver_data = TMP513_MAX_CHANNELS },
+	{
+		.name = "tmp512",
+		.driver_data = TMP512_MAX_CHANNELS,
+	}, {
+		.name = "tmp513",
+		.driver_data = TMP513_MAX_CHANNELS,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, tmp51x_id);
 
 static const struct of_device_id tmp51x_of_match[] = {
-	{ .compatible = "ti,tmp512", .data = (void *)TMP512_MAX_CHANNELS },
-	{ .compatible = "ti,tmp513", .data = (void *)TMP513_MAX_CHANNELS },
+	{
+		.compatible = "ti,tmp512",
+		.data = (void *)TMP512_MAX_CHANNELS,
+	}, {
+		.compatible = "ti,tmp513",
+		.data = (void *)TMP513_MAX_CHANNELS,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(of, tmp51x_of_match);
diff --git a/drivers/hwmon/tps23861.c b/drivers/hwmon/tps23861.c
index 7c90baa4f573..cc46c34a006f 100644
--- a/drivers/hwmon/tps23861.c
+++ b/drivers/hwmon/tps23861.c
@@ -549,8 +549,8 @@ static int tps23861_probe(struct i2c_client *client)
 }
 
 static const struct of_device_id tps23861_of_match[] = {
-	{ .compatible = "ti,tps23861", },
-	{ },
+	{ .compatible = "ti,tps23861" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tps23861_of_match);
 
diff --git a/drivers/hwmon/tsc1641.c b/drivers/hwmon/tsc1641.c
index a27f8ad2ac22..fed94c7b975f 100644
--- a/drivers/hwmon/tsc1641.c
+++ b/drivers/hwmon/tsc1641.c
@@ -728,7 +728,7 @@ MODULE_DEVICE_TABLE(i2c, tsc1641_id);
 
 static const struct of_device_id tsc1641_of_match[] = {
 	{ .compatible = "st,tsc1641" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, tsc1641_of_match);
 
diff --git a/drivers/hwmon/ultra45_env.c b/drivers/hwmon/ultra45_env.c
index 1b6dbfb2ccc7..93253f3c1da5 100644
--- a/drivers/hwmon/ultra45_env.c
+++ b/drivers/hwmon/ultra45_env.c
@@ -307,7 +307,7 @@ static const struct of_device_id env_match[] = {
 		.name = "env-monitor",
 		.compatible = "SUNW,ebus-pic16f747-env",
 	},
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, env_match);
 
diff --git a/drivers/hwmon/vt8231.c b/drivers/hwmon/vt8231.c
index e38c6b6653d8..2487f09e2871 100644
--- a/drivers/hwmon/vt8231.c
+++ b/drivers/hwmon/vt8231.c
@@ -927,7 +927,6 @@ static const struct pci_device_id vt8231_pci_ids[] = {
 	{ PCI_DEVICE(PCI_VENDOR_ID_VIA, PCI_DEVICE_ID_VIA_8231_4) },
 	{ 0, }
 };
-
 MODULE_DEVICE_TABLE(pci, vt8231_pci_ids);
 
 static int vt8231_device_add(unsigned short address)
diff --git a/drivers/hwmon/w83773g.c b/drivers/hwmon/w83773g.c
index 61e6df374d71..c46e6fb04c2f 100644
--- a/drivers/hwmon/w83773g.c
+++ b/drivers/hwmon/w83773g.c
@@ -37,14 +37,13 @@ static const struct i2c_device_id w83773_id[] = {
 	{ .name = "w83773g" },
 	{ }
 };
-
 MODULE_DEVICE_TABLE(i2c, w83773_id);
 
 static const struct of_device_id w83773_of_match[] = {
 	{
-		.compatible = "nuvoton,w83773g"
+		.compatible = "nuvoton,w83773g",
 	},
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, w83773_of_match);
 
diff --git a/drivers/hwmon/w83781d.c b/drivers/hwmon/w83781d.c
index 738860484183..0c35a2a6febd 100644
--- a/drivers/hwmon/w83781d.c
+++ b/drivers/hwmon/w83781d.c
@@ -1559,10 +1559,19 @@ static struct w83781d_data *w83781d_update_device(struct device *dev)
 }
 
 static const struct i2c_device_id w83781d_ids[] = {
-	{ .name = "w83781d", .driver_data = w83781d },
-	{ .name = "w83782d", .driver_data = w83782d },
-	{ .name = "w83783s", .driver_data = w83783s },
-	{ .name = "as99127f", .driver_data = as99127f },
+	{
+		.name = "w83781d",
+		.driver_data = w83781d,
+	}, {
+		.name = "w83782d",
+		.driver_data = w83782d,
+	}, {
+		.name = "w83783s",
+		.driver_data = w83783s,
+	}, {
+		.name = "as99127f",
+		.driver_data = as99127f,
+	},
 	{ /* LIST END */ }
 };
 MODULE_DEVICE_TABLE(i2c, w83781d_ids);
@@ -1573,7 +1582,7 @@ static const struct of_device_id w83781d_of_match[] = {
 	{ .compatible = "winbond,w83782d" },
 	{ .compatible = "winbond,w83783s" },
 	{ .compatible = "asus,as99127f" },
-	{ },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, w83781d_of_match);
 
diff --git a/drivers/hwmon/w83795.c b/drivers/hwmon/w83795.c
index 28722bf3e9eb..45b03eac559f 100644
--- a/drivers/hwmon/w83795.c
+++ b/drivers/hwmon/w83795.c
@@ -2243,8 +2243,13 @@ static void w83795_remove(struct i2c_client *client)
 
 
 static const struct i2c_device_id w83795_id[] = {
-	{ .name = "w83795g", .driver_data = w83795g },
-	{ .name = "w83795adg", .driver_data = w83795adg },
+	{
+		.name = "w83795g",
+		.driver_data = w83795g,
+	}, {
+		.name = "w83795adg",
+		.driver_data = w83795adg,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, w83795_id);
diff --git a/drivers/hwmon/xgene-hwmon.c b/drivers/hwmon/xgene-hwmon.c
index 0823882189aa..bca07c563333 100644
--- a/drivers/hwmon/xgene-hwmon.c
+++ b/drivers/hwmon/xgene-hwmon.c
@@ -730,8 +730,8 @@ static void xgene_hwmon_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id xgene_hwmon_of_match[] = {
-	{.compatible = "apm,xgene-slimpro-hwmon"},
-	{}
+	{ .compatible = "apm,xgene-slimpro-hwmon" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, xgene_hwmon_of_match);
 
-- 
2.53.0


