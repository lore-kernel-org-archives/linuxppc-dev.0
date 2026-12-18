Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2896606A686
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 15:29:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AmFUon7g
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrWm32vmWz3bsR;
	Sat, 19 Dec 2026 02:29:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797607763;
	cv=none; b=KEsW0P5ifkbKLQxtBMY8j+ZstbhX9RLPlnN3ro0XmxRbi4Vu+PnfcFaLId+1c2Agv0eXKreXGYdkCRoBeVICkYyZFAdJVlfbtmf0zj7jFk8vnqVaO46aFkB0UnCceJexXJsivPrb0VQor+Mez8iJ2RGTETAehBx/Jreg/jI8/aM2dI+ilZZ+BikfqfPZLf6rjZ+8zlpiXGS7cZJGv1ZdV7s+AyySXop0iy6IPKmXpDbFX73TIt8xdgzOrSI9XAmjeqBhhpq2oBA5x0p+PzRs4TEd8Lcod/tIjE3QnFskc0oAYzOTf2Kn4D9SD8m0SIux21xKG4eydtSLN+uDdw0FuA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797607763; c=relaxed/relaxed;
	bh=gUeXQwHplkNiia5NPszzwrfxwRK3n1XDYT5sJpVe+9o=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=Db02vqP211kQIpx8CkmwVDfppDIfG2y553KAL9t/VE9KBCtAr5r7MBldvQsB8ap+k42RPCirep9PeIhG4NhjmcNGO/PzbU+jMbzzYirqAGG8Yf7dg+K8oZwje/LZJX0fLeEyr1LhVe954QuVWrnGzjS7zoPpgixVP3b53+aXZ3a0U5ZI/GDbvuhuPExLrzHFtsEaTC4Kj+dTKXAM5dhMPZE385ekwgr7mX+Q/uJbC5lEblM7rlWeJ0lpMKxZzsJDzHPMMnbvyjAzbGvBQvanay2NHlo+XAZXnkiRhX2+95pGWtwEYAW1Ha9ULMQ6+6rBdO9qHrJleDC3LXhaiia16Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=baylibre.com; dkim=pass (2048-bit key; secure) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AmFUon7g; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com; envelope-from=ukleinek@baylibre.com; receiver=lists.ozlabs.org) smtp.mailfrom=baylibre.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AmFUon7g;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=baylibre.com (client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com; envelope-from=ukleinek@baylibre.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com [IPv6:2a00:1450:4864:20::42c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrWly1Lqdz2xqv
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 02:29:15 +1100 (AEDT)
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4ee4098b973so121618f8f.2
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 07:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797607753; x=1798212553; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gUeXQwHplkNiia5NPszzwrfxwRK3n1XDYT5sJpVe+9o=;
        b=AmFUon7guBqwQwCJZvV4hnPxGnjyc+a3/gLMIWEHM4ng4YivYbpLSfbb9ISlKHtOpc
         AHN7Fvt0dgHPhPv3NhfJuISr9LgIy0Sz/Pawz6/ITURlXEThJ6ObSN30V0O2CbOaZ37f
         +0CmpAFBix2hinhKlyQYZaFSqLI7L9y2FSjdJgNLQa+IKr5G3hQ0VdH8qH/hpT87cnIk
         oPbcoeFWP7ek9+JbmfdK2INuriPFPxXbQlk7cE/msFqV5TjzuTbCER7QXrQ4kKVIL8Ds
         vrqFl0HJH/h8boLkGOi3TRLJyvNQciXfW4lyilZJrUvHEKLtgRQC6qgzyST4hCWlTYrB
         AkNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607753; x=1798212553;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gUeXQwHplkNiia5NPszzwrfxwRK3n1XDYT5sJpVe+9o=;
        b=weEL4NcPYYmEL6fm4xDU0+E6JxJCdWofIdhyoefvO2NjtiIDDFZiDcrnnFD5R+zE0r
         uSMpaRwthMdi2hY8XzXDoy6YngYKAPb3WPKyEUqPUtRPgai3pDBnDaCb1bEPMHdI0Ntt
         /VNKoHxNjECFIZ7VM7lbEtlF5znRTIUT1uEygeUHjNO2K0oh0lqNG/4jqatDiA+FiLMI
         f4FmNHaEvcfPi10IB0pdXc03or0E3ivdGAHWHn7HDjbd3aWHlz0Y18F4UYZ3qp4j4PHm
         TVMhVdieKZfvC2fPWazxDqwlo0ykbKUIbooEzlIIUblTPPNsnt9sb0ybrFRziDzJDtH8
         uvaA==
X-Forwarded-Encrypted: i=1; AL+hErH9fhdFTePHSX53bf4alb1s9T+2S4UMmEX1k+kr4ahNPgghG+1MzPagltFAKbgr0LCizpnkyg8v999fkUU=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGqne/gTjuLpmeOOVYXo95Z1vT95yw93sHrlRJ93PiSqT0xUl5m
	aMXBJxbuV6oWyEwfQ3MORS+N+AsgWla3kUVzGxyOA7OoqbQ1AoMF/JIOgW29X4+8KC4=
X-Gm-Gg: AZFdTZcUzK9WGKDcDMFiTyeJ4PO9UHaMYi018HPqsLaRjmIAXjAEGaoCINlKh2Ue577
	aFcj4I5tYYD3MF62cykF74eu8LRSpcRycBlO88bcQOHzM/RdU7d5PS7+nvox7RNcYoKa/4O/FuG
	ZizRZrx8lqGucOxZydLFn4xnS62Pc+Dj0NYtHAclA+Ii2oj/SVqDNryD5aq0sMZkoImqk5g8b9Q
	vfktspxsHP3CjLrEzb3KKMwnASQ1BYtAIZ865rY6b+J0lbk2EFa+uxZk1tcM6YYfQh61FBE6o0U
	zNTs6ZkpalYOCJOnuAa5RRp212izF3aGfpcu3/91W0M6fZ2uOt5EWZ6GIkFLS3pkQ2I4wAEuhw2
	sSaciCtIULiPthZkoPktODeluH/2PiO2ARfAls59GkLnkWbSielTy6oGM3IVHtHV4dEcu2PLGJ9
	VyOSFQse0wLPtqxUDnDBhfpIrsJTxlOpyPz3GTS7/DEV+Zsm3YqDWcV+zVfixn2kO6wrzUYKDqi
	QujFCHf6IF234/3UB8pI5d8mwBdcuBWaKPcPAwmGxBP5SPrt90/O2G0xLuTUaFC5cY/O6Nn+aZF
	hfqOKBobuTL/yOZL1yApnpdMXtMSRakD4+VHTDdxkr/7Z0hAXcQnJ6Swoo+nWifOpDBvQVUY0F2
	cPb7b8U0yb5izJpGhfr50Gwa98/mcZzvncqvKCg==
X-Received: by 2002:a05:6000:2301:b0:4ec:d913:46be with SMTP id ffacd0b85a97d-4ecd9134864mr7464436f8f.53.1797607752467;
        Fri, 18 Dec 2026 07:29:12 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea554761dbsm19351641f8f.0.2026.12.18.07.29.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:29:11 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Charles Hsu <hsu.yungteng@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	linux-hwmon@vger.kernel.org,
	=?utf-8?q?Carsten_Spie=C3=9F?= <mail@carsten-spiess.de>,
	Zev Weiss <zev@bewilderbeest.net>,
	Robert Marko <robert.marko@sartura.hr>,
	Leo Yang <leo.yang.sy0@gmail.com>,
	Cedric Encarnacion <cedricjustine.encarnacion@analog.com>,
	Noah Wang <noahwang.wang@outlook.com>,
	Wensheng Wang <wenswang@yeah.net>,
	Cosmo Chou <chou.cosmo@gmail.com>,
	Vincent Jardin <vjardin@free.fr>,
	Duke Du <dukedu83@gmail.com>,
	Luka Perkov <luka.perkov@sartura.hr>,
	Igor Reznichenko <igor@reznichenko.net>,
	Debjit Ghosh <debjit.ghosh@hpe.com>,
	Georgi Vlaev <gvlaev@juniper.net>,
	=?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Colin Huang <u8813345@gmail.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Yuxi Wang <Yuxi.Wang@monolithicpower.com>,
	Benedikt Niedermayr <benedikt.niedermayr@siemens.com>,
	Abdurrahman Hussain <abdurrahman@nexthop.ai>,
	Delphine CC Chiu <Delphine_CC_Chiu@Wiwynn.com>,
	Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	Sanman Pradhan <psanman@juniper.net>,
	linux-gpio@vger.kernel.org,
	Henrik Rydberg <rydberg@bitmath.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	arm-scmi@vger.kernel.org,
	James Seo <james@equiv.tech>,
	Ethan Jimmy <duhxu0@gmail.com>,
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
	Andre Werner <andre.werner@systec-electronic.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Brett Creeley <brett.creeley@amd.com>,
	Guillaume Ligneul <guillaume.ligneul@gmail.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Jonas Malaco <jonas@protocubo.io>,
	Ninad Palsule <ninad@linux.ibm.com>,
	Vasileios Amoiridis <vasileios.amoiridis@cern.ch>,
	Saravanan Sekar <sravanhome@gmail.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	=?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Michael Walle <mwalle@kernel.org>,
	Steen Hegelund <Steen.Hegelund@microchip.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com,
	Changhuang Liang <changhuang.liang@starfivetech.com>,
	Maximilian Luz <luzmaximilian@gmail.com>,
	Ivor Wanders <ivor@iwanders.net>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	linux-input@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	linuxppc-dev@lists.ozlabs.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	openbmc@lists.ozlabs.org,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH 00/20] hwmon: Various improvements around *_device_id arrays
Date: Fri, 18 Dec 2026 16:27:56 +0100
Message-ID: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=14786; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=eK86pSPH31NO1WE3YVoH7M1iU55FCT4hA/hVNjk6rdM=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrJVD+CYBkhDmzTt9bhV/AJHKkmfuaWnELABScf VJHW3urvJGJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayVQ/gAKCRCPgPtYfRL+ TkMNCACoHKo9cqGE7UUi70fj4jAIyEQ9Dcv9i6Vhdms6AYZWMA1qeM7zcSPHNr8cl9bFlR0IOXE jizeWbfLGv48J0/0aap7wu82pFs4S/rZ+KotTAnn8KbOcNCJDO63uC3r452MQLIphkUWKFXGt5M ItAAXWMKBDbtZ74XazYZxgYgrz5LS3TyiWAXD1C/tmeBgW8BExzQCSv/gHa+xuJeDevO1zSILBV XMXn5hWb2sX89RDXEHCTyXvo72GqZF8/c6KKkOLacvHIZ+Ioh9Rbp2VnccrxPD6jO/8C/F0l47e zyRvi1Ue0Go7dTgDHTeOaLLGxmRbQs2OULw8r6b5YuJu/ux7
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

I want to make .driver_data for various *_device_id structs an anonymous
union. See
https://lore.kernel.org/all/cover.1780048925.git.u.kleine-koenig@baylibre.com/
for a more verbose description of the quest. The overall goal is to
improve on type-safety and handle platforms with
sizeof(void*) > sizeof(long)[1].

To be able to do that, all the structs must use designated
initializers---this is only a small downside because designated
initializers are generally better readable for humans.

This series converts the drivers below drivers/hwmon to these designated
with a few changes left and right of that.

Apart from the first 5 patches the modifications don't introduce changes
to the compiled drivers, which I verified for x86_64 and arm64.

The last patch is only about unifying how the various *_device_id are
written. If you consider that churn, just drop it. It's not important
for my quest.

Best regards
Uwe

[1] This is about CHERI[2]. These machines are not yet supported by Linux
    but this is being worked on. This series is nice because it has
    benefit for mainline and paves the way for CHERI at the same time.
[2] https://lwn.net/Articles/1037974/

Uwe Kleine-König (20):
  hwmon: Enable device-tree autoloading for various drivers
  hwmon: Drop __maybe_unused for various *_device_id
  hwmon: (pmbus/max20751) Unconditionally reference of_device_id array
  hwmon: (isl28022) Reference of device table in driver struct
  hwmon: (axi-fan-control) Simplify device matching
  hwmon: (pmbus/e50sn12051) Drop unused assignment of i2c_device_id
    driver data
  hwmon: (pmbus/mp2985) Drop unused assignment of i2c_device_id driver
    data
  hwmon: (pmbus/mp5926) Drop unused assignment of i2c_device_id driver
    data
  hwmon: (pmbus/mp29502) Drop unused assignment of i2c_device_id driver
    data
  hwmon: (adt7310) Drop unused assignment of spi_device_id driver data
  hwmon: (ltc2947) Drop unused assignment of spi_device_id driver data
  hwmon: (max31722) Drop unused assignment of spi_device_id driver data
  hwmon: (simatic-ipc-ec-sensors) Use designated initializer for
    acpi_device_id array
  hwmon: Use designated initializers for i2c_device_id arrays
  hwmon: Use designated initializer for dmi_system_id arrays
  hwmon: (raspberrypi-pmic) Use designated initializer for
    platform_device_id array
  hwmon: (scmi-hwmon) Use designated initializer for scmi_device_id
    array
  hwmon: Use designated initializers for spi_device_id arrays
  hwmon: (hp-wmi-sensors) Use designated initializer for wmi_device_id
    array
  hwmon: Unify style of various *_device_id arrays

 drivers/hwmon/acer-aspire14-ec.c        |   2 +-
 drivers/hwmon/acpi_power_meter.c        |   7 +-
 drivers/hwmon/ad7314.c                  |  13 +-
 drivers/hwmon/ad7414.c                  |   6 +-
 drivers/hwmon/ad7418.c                  |  26 +-
 drivers/hwmon/adc128d818.c              |   6 +-
 drivers/hwmon/adcxx.c                   |  19 +-
 drivers/hwmon/adm1025.c                 |   9 +-
 drivers/hwmon/adm1031.c                 |   9 +-
 drivers/hwmon/adm1177.c                 |   2 +-
 drivers/hwmon/adm9240.c                 |  13 +-
 drivers/hwmon/ads7828.c                 |  17 +-
 drivers/hwmon/adt7310.c                 |   6 +-
 drivers/hwmon/adt7462.c                 |   2 +-
 drivers/hwmon/adt7475.c                 |  27 +-
 drivers/hwmon/aht10.c                   |  29 +-
 drivers/hwmon/amc6821.c                 |   5 +-
 drivers/hwmon/applesmc.c                |  78 +++--
 drivers/hwmon/aquacomputer_d5next.c     |   1 -
 drivers/hwmon/as370-hwmon.c             |   2 +-
 drivers/hwmon/asc7621.c                 |  10 +-
 drivers/hwmon/aspeed-g6-pwm-tach.c      |   2 +-
 drivers/hwmon/aspeed-pwm-tacho.c        |   6 +-
 drivers/hwmon/asus-ec-sensors.c         |   5 +-
 drivers/hwmon/asus_atk0110.c            |   4 +-
 drivers/hwmon/asus_rog_ryujin.c         |  27 +-
 drivers/hwmon/asus_wmi_sensors.c        |   2 +-
 drivers/hwmon/axi-fan-control.c         |  22 +-
 drivers/hwmon/chipcap2.c                |   2 +-
 drivers/hwmon/corsair-cpro.c            |   2 +-
 drivers/hwmon/corsair-psu.c             |   2 +-
 drivers/hwmon/dell-smm-hwmon.c          |   1 -
 drivers/hwmon/dme1737.c                 |   9 +-
 drivers/hwmon/ds1621.c                  |  21 +-
 drivers/hwmon/eic7700-pvt.c             |   2 +-
 drivers/hwmon/emc1403.c                 |  66 ++++-
 drivers/hwmon/emc1812.c                 |  31 +-
 drivers/hwmon/emc2305.c                 |   4 +-
 drivers/hwmon/fs1603.c                  |  54 ++--
 drivers/hwmon/fschmd.c                  |  29 +-
 drivers/hwmon/g762.c                    |   2 +-
 drivers/hwmon/gigabyte_waterforce.c     |   1 -
 drivers/hwmon/gpd-fan.c                 |  11 +-
 drivers/hwmon/gpio-fan.c                |   4 +-
 drivers/hwmon/gsc-hwmon.c               |   4 +-
 drivers/hwmon/gxp-fan-ctrl.c            |   4 +-
 drivers/hwmon/hih6130.c                 |   6 +-
 drivers/hwmon/honor-fmi.c               |   2 +-
 drivers/hwmon/hp-wmi-sensors.c          |   4 +-
 drivers/hwmon/hs3001.c                  |   5 +-
 drivers/hwmon/i5500_temp.c              |   1 -
 drivers/hwmon/ibmpowernv.c              |   4 +-
 drivers/hwmon/iio_hwmon.c               |   2 +-
 drivers/hwmon/ina209.c                  |   6 +-
 drivers/hwmon/ina238.c                  |  41 ++-
 drivers/hwmon/ina2xx.c                  |  65 +++--
 drivers/hwmon/ina3221.c                 |   2 +-
 drivers/hwmon/ionic-hwmon.c             |   4 +-
 drivers/hwmon/isl28022.c                |   5 +-
 drivers/hwmon/jc42.c                    |   2 +-
 drivers/hwmon/kbatt.c                   |   2 +-
 drivers/hwmon/kfan.c                    |   2 +-
 drivers/hwmon/lan966x-hwmon.c           |   2 +-
 drivers/hwmon/lan969x-fan.c             |   2 +-
 drivers/hwmon/lenovo-ec-sensors.c       |   2 +-
 drivers/hwmon/lm63.c                    |  31 +-
 drivers/hwmon/lm70.c                    |  29 +-
 drivers/hwmon/lm73.c                    |   3 +-
 drivers/hwmon/lm75.c                    | 201 ++++++++-----
 drivers/hwmon/lm78.c                    |   9 +-
 drivers/hwmon/lm83.c                    |   9 +-
 drivers/hwmon/lm85.c                    |  79 +++--
 drivers/hwmon/lm87.c                    |   2 +-
 drivers/hwmon/lm90.c                    | 257 +++++++++++-----
 drivers/hwmon/lm92.c                    |   9 +-
 drivers/hwmon/lm95234.c                 |   9 +-
 drivers/hwmon/lm95245.c                 |   6 +-
 drivers/hwmon/lochnagar-hwmon.c         |   2 +-
 drivers/hwmon/ltc2945.c                 |   5 +-
 drivers/hwmon/ltc2947-core.c            |   2 +-
 drivers/hwmon/ltc2947-spi.c             |   4 +-
 drivers/hwmon/ltc4151.c                 |   6 +-
 drivers/hwmon/ltc4222.c                 |   1 -
 drivers/hwmon/ltc4260.c                 |   1 -
 drivers/hwmon/ltc4261.c                 |   1 -
 drivers/hwmon/ltc4282.c                 |   2 +-
 drivers/hwmon/ltc4283.c                 |   2 +-
 drivers/hwmon/ltq-cputemp.c             |   2 +-
 drivers/hwmon/macsmc-hwmon.c            |   2 +-
 drivers/hwmon/max1111.c                 |  19 +-
 drivers/hwmon/max16065.c                |  26 +-
 drivers/hwmon/max1619.c                 |   5 +-
 drivers/hwmon/max1668.c                 |  13 +-
 drivers/hwmon/max31722.c                |   6 +-
 drivers/hwmon/max31730.c                |   6 +-
 drivers/hwmon/max31760.c                |   2 +-
 drivers/hwmon/max31827.c                |  19 +-
 drivers/hwmon/max6621.c                 |   4 +-
 drivers/hwmon/max6639.c                 |   5 +-
 drivers/hwmon/max6650.c                 |  19 +-
 drivers/hwmon/max6697.c                 |  67 +++--
 drivers/hwmon/mc13783-adc.c             |   5 +-
 drivers/hwmon/mc34vr500.c               |  10 +-
 drivers/hwmon/mcp3021.c                 |  18 +-
 drivers/hwmon/mcp9982.c                 |  41 ++-
 drivers/hwmon/nct6775-i2c.c             | 112 +++++--
 drivers/hwmon/nct7363.c                 |   4 +-
 drivers/hwmon/npcm750-pwm-fan.c         |  11 +-
 drivers/hwmon/nsa320-hwmon.c            |   4 +-
 drivers/hwmon/ntc_thermistor.c          |  84 +++---
 drivers/hwmon/nzxt-kraken2.c            |   1 -
 drivers/hwmon/nzxt-kraken3.c            |   1 -
 drivers/hwmon/nzxt-smart2.c             |   5 +-
 drivers/hwmon/occ/p8_i2c.c              |   2 +-
 drivers/hwmon/occ/p9_sbe.c              |   2 +-
 drivers/hwmon/pmbus/acbel-fsg032.c      |   2 +-
 drivers/hwmon/pmbus/adm1275.c           |  73 +++--
 drivers/hwmon/pmbus/adp1050.c           |  38 ++-
 drivers/hwmon/pmbus/aps-379.c           |   6 +-
 drivers/hwmon/pmbus/bel-pfe.c           |  10 +-
 drivers/hwmon/pmbus/bpa-rs600.c         |  15 +-
 drivers/hwmon/pmbus/crps.c              |   2 +-
 drivers/hwmon/pmbus/d1u74t.c            |   6 +-
 drivers/hwmon/pmbus/delta-ahe50dc-fan.c |   4 +-
 drivers/hwmon/pmbus/dps920ab.c          |   9 +-
 drivers/hwmon/pmbus/e50sn12051.c        |   7 +-
 drivers/hwmon/pmbus/fs1412.c            |  18 +-
 drivers/hwmon/pmbus/fsp-3y.c            |   9 +-
 drivers/hwmon/pmbus/hac300s.c           |   2 +-
 drivers/hwmon/pmbus/ibm-cffps.c         |  21 +-
 drivers/hwmon/pmbus/ina233.c            |   6 +-
 drivers/hwmon/pmbus/inspur-ipsps.c      |   2 +-
 drivers/hwmon/pmbus/ir35221.c           |   1 -
 drivers/hwmon/pmbus/ir36021.c           |   6 +-
 drivers/hwmon/pmbus/ir38064.c           |   7 +-
 drivers/hwmon/pmbus/irps5401.c          |   1 -
 drivers/hwmon/pmbus/isl68137.c          | 373 ++++++++++++++++++------
 drivers/hwmon/pmbus/lm25066.c           |  48 ++-
 drivers/hwmon/pmbus/lt3074.c            |   6 +-
 drivers/hwmon/pmbus/lt7182s.c           |   7 +-
 drivers/hwmon/pmbus/ltc2978.c           | 133 ++++++---
 drivers/hwmon/pmbus/ltc4286.c           |   8 +-
 drivers/hwmon/pmbus/lx1308.c            |   3 +-
 drivers/hwmon/pmbus/max16064.c          |   1 -
 drivers/hwmon/pmbus/max16601.c          |  17 +-
 drivers/hwmon/pmbus/max20730.c          |  37 ++-
 drivers/hwmon/pmbus/max20751.c          |  27 +-
 drivers/hwmon/pmbus/max20826.c          |  42 ++-
 drivers/hwmon/pmbus/max20830.c          |   2 +-
 drivers/hwmon/pmbus/max20860a.c         |   6 +-
 drivers/hwmon/pmbus/max31785.c          |   3 +-
 drivers/hwmon/pmbus/max34440.c          |  49 +++-
 drivers/hwmon/pmbus/max8688.c           |   1 -
 drivers/hwmon/pmbus/mp2856.c            |  23 +-
 drivers/hwmon/pmbus/mp2888.c            |   9 +-
 drivers/hwmon/pmbus/mp2891.c            |   6 +-
 drivers/hwmon/pmbus/mp2925.c            |   8 +-
 drivers/hwmon/pmbus/mp29502.c           |   8 +-
 drivers/hwmon/pmbus/mp2975.c            |  28 +-
 drivers/hwmon/pmbus/mp2985.c            |  10 +-
 drivers/hwmon/pmbus/mp2993.c            |   6 +-
 drivers/hwmon/pmbus/mp5023.c            |   9 +-
 drivers/hwmon/pmbus/mp5920.c            |   1 -
 drivers/hwmon/pmbus/mp5926.c            |   4 +-
 drivers/hwmon/pmbus/mp5990.c            |  20 +-
 drivers/hwmon/pmbus/mp9941.c            |   6 +-
 drivers/hwmon/pmbus/mp9945.c            |  10 +-
 drivers/hwmon/pmbus/mpq7932.c           |  11 +-
 drivers/hwmon/pmbus/mpq82d00.c          |  10 +-
 drivers/hwmon/pmbus/mpq8646.c           |   8 +-
 drivers/hwmon/pmbus/mpq8785.c           |  40 ++-
 drivers/hwmon/pmbus/pim4328.c           |  33 ++-
 drivers/hwmon/pmbus/pli1209bc.c         |   3 +-
 drivers/hwmon/pmbus/pm6764tr.c          |   9 +-
 drivers/hwmon/pmbus/pmbus.c             | 134 ++++++---
 drivers/hwmon/pmbus/pxe1610.c           |   1 -
 drivers/hwmon/pmbus/q54sj108a2.c        |  29 +-
 drivers/hwmon/pmbus/sq24860.c           |   6 +-
 drivers/hwmon/pmbus/stef48h28.c         |   9 +-
 drivers/hwmon/pmbus/tda38640.c          |   8 +-
 drivers/hwmon/pmbus/tda38740.c          |  12 +-
 drivers/hwmon/pmbus/tps25990.c          |  22 +-
 drivers/hwmon/pmbus/tps40422.c          |   1 -
 drivers/hwmon/pmbus/tps53679.c          |  93 ++++--
 drivers/hwmon/pmbus/tps546d24.c         |   8 +-
 drivers/hwmon/pmbus/ucd9000.c           |  49 ++--
 drivers/hwmon/pmbus/ucd9200.c           |  55 ++--
 drivers/hwmon/pmbus/vt7505.c            |  26 +-
 drivers/hwmon/pmbus/xdp710.c            |   2 +-
 drivers/hwmon/pmbus/xdp720.c            |  20 +-
 drivers/hwmon/pmbus/xdpe12284.c         |  13 +-
 drivers/hwmon/pmbus/xdpe152c4.c         |  11 +-
 drivers/hwmon/pmbus/xdpe1a2g7b.c        |   7 +-
 drivers/hwmon/pmbus/zl6100.c            |  89 ++++--
 drivers/hwmon/powerz.c                  |   1 -
 drivers/hwmon/powr1220.c                |  10 +-
 drivers/hwmon/prom21-xhci.c             |   2 +-
 drivers/hwmon/pt5161l.c                 |  10 +-
 drivers/hwmon/pwm-fan.c                 |   4 +-
 drivers/hwmon/raspberrypi-pmic-hwmon.c  |   2 +-
 drivers/hwmon/scmi-hwmon.c              |   7 +-
 drivers/hwmon/scpi-hwmon.c              |  11 +-
 drivers/hwmon/sg2042-mcu.c              |   2 +-
 drivers/hwmon/sht15.c                   |   2 +-
 drivers/hwmon/sht3x.c                   |  23 +-
 drivers/hwmon/sht4x.c                   |  18 +-
 drivers/hwmon/shtc1.c                   |  13 +-
 drivers/hwmon/simatic-ipc-ec-sensors.c  |   7 +-
 drivers/hwmon/sis5595.c                 |   1 -
 drivers/hwmon/sl28cpld-hwmon.c          |   2 +-
 drivers/hwmon/sparx5-temp.c             |   2 +-
 drivers/hwmon/spd5118.c                 |   2 +-
 drivers/hwmon/starfive-pwm-fan.c        |   2 +-
 drivers/hwmon/stts751.c                 |   9 +-
 drivers/hwmon/surface_fan.c             |   2 +-
 drivers/hwmon/surface_temp.c            |   2 +-
 drivers/hwmon/tc654.c                   |   1 -
 drivers/hwmon/thmc50.c                  |   9 +-
 drivers/hwmon/tmp102.c                  |   2 +-
 drivers/hwmon/tmp103.c                  |   6 +-
 drivers/hwmon/tmp108.c                  |  28 +-
 drivers/hwmon/tmp401.c                  |  37 ++-
 drivers/hwmon/tmp421.c                  |  37 ++-
 drivers/hwmon/tmp464.c                  |  19 +-
 drivers/hwmon/tmp513.c                  |  18 +-
 drivers/hwmon/tps23861.c                |   8 +-
 drivers/hwmon/tsc1641.c                 |   6 +-
 drivers/hwmon/ultra45_env.c             |   2 +-
 drivers/hwmon/vt8231.c                  |   1 -
 drivers/hwmon/w83773g.c                 |   9 +-
 drivers/hwmon/w83781d.c                 |  19 +-
 drivers/hwmon/w83795.c                  |   9 +-
 drivers/hwmon/xgene-hwmon.c             |   4 +-
 233 files changed, 2790 insertions(+), 1354 deletions(-)


base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
-- 
2.53.0


