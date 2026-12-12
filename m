Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09E1D606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zTmheB1B
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhvv55Yvz3c9k;
	Sat, 12 Dec 2026 21:07:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:38::4"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797070075;
	cv=none; b=QfyQeA7iCuaX2SveiedTKQiD2ASlX4SqM6+TH57PrA5TVN1Hw9BRMbOQ2ohEjrOocM5BJGrgKBzLU2f3pssr+/KMl+hhFFD1OubzMb1u/13j/0G83YR4lAP5Bh+SzHfkDFI2UpqYXD6EEnhwlSp6Cze0pnWKyrNVIAABKrt6qsz/tEqljYdbHxHF5WFI7AyhdtNO0qoBHsiv5zIgrYBUVtBMyfdsz3XKKu/9z/WreX6CUzheeDY9Umgf5Z4QnMlhFYRDzqBOYE78dYiz4U8Fxp8K9/VNos1SBKpNY8QcU2ZoplPhO4FUhk/d9o1MaOO51L2Ywsdca1GIDC3BcDyDsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797070075; c=relaxed/relaxed;
	bh=QUSw0qNKKUOWu29d4h7x4d/mSlD7Gwzbgy18J6zhn40=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=UBl+Xsb68CRLrly00JSVSMeUbJMS3B0RSof11FDORGpzNEgYBfS+Mu00C+lZZtKvoHyrXz49Tj73Vj2RzpCLm22BCNi8VJcczAxw1V7PP8z6h8dKUPPnAuON4J5Xokfh0g6vuV2/U2xtdi035RoT2lEJTyZj4uye8FdCDsZknLHc26Sv70SL0aNwmmcb3yR0VL75Wx3ywriLaxRyj6pqzFQkTtzZ2y0H1xtuZbmVo4khHqzrJtEGxy8+kiWppVFLkkIeRRjcdLltWNg7z5E/JHb2tiWDWNEgeToGslC/PZ5FLCyPDNbPHeCVu4GEyE1d/gRvHnD7ntkt19hxLKIxng==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zTmheB1B; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:38::4; helo=mail-dl2-x04.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zTmheB1B;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:38::4; helo=mail-dl2-x04.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl2-x04.google.com (mail-dl2-x04.google.com [IPv6:2607:f8b0:4864:38::4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhvs2FVJz3c2L
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:07:53 +1100 (AEDT)
Received: by mail-dl2-x04.google.com with SMTP id a92af1059eb24-1b5e3f5d33eso819759c88.0
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 02:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070071; x=1797674871; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QUSw0qNKKUOWu29d4h7x4d/mSlD7Gwzbgy18J6zhn40=;
        b=zTmheB1BscIdvOZmUfanL23PDbf2aPC0w704dOFnvNq3rmjP+WJhK3tT8Ik0He40l1
         VEptpO3mBl4RaDQKFBb+YPqlkdu2geyPr5QNEYxUDpiQzqtRWK0FhVfzDgyCkmz5odAX
         9WSb9fh52HzBI8saAYKoi4Mwo6vMJyjbXz5ZnsY3DNb17D2yHz2UFycvMI/2Vk9hx2uD
         83lzZMG04ksJ92ULvku0GdRsgh4Thpp2eFyTdu0PQ842j+oCFppd/mf9QzKsNaM7bwGB
         4SQhx47oJEH+4AmdLC5gdo4kWldFFIiKYWX752QQmdX8LtPKimqDywIHV0AasCS36n/k
         SeoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070071; x=1797674871;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QUSw0qNKKUOWu29d4h7x4d/mSlD7Gwzbgy18J6zhn40=;
        b=xVO1YsUJ9vG9yyET5r9XrPO7/yHyWvwbBsaNEQXtmIvrmSz9LFdQGfRfsJQgRrSXU9
         kksrMHGQ9PnVhMM7QcMKFIG/W/GoAfWQX0akdtGnvtx+SiaxYylWi9hWgTghSaicUNKt
         Hghh2kzPr3J6PU8nAc5z6tqUUhqUJ71zW2olI6mKi8fK6IPqk78qPGnEp6/43FGNY4Rj
         NRjgrILOnja3K6ECmeuWoqhE3HDnn2G74IYZ2wTiCP3Hbl34jDaTN84/AFsG+VUXBelP
         TxIczvPh+ARMymryEiJw7wcG4yD4qgcJ2u4MKyR1/7vixMzpm45yRTeHuPQcbDvXLXOG
         pjIw==
X-Forwarded-Encrypted: i=1; AL+hErF5DtVzb0tud0DxjTmlAq1K5og6sn+h/oyuq0Z90rTc2tEQGrldB6Z1yH4dQVEC6i37tBUyqQ18p7PJ5GY=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/FXru3z4ftc8KSpYOqa7kQfQq/gznYomdqgUkZmMlUxNr3AokV
	ppINSyfbvt6Tlgx3R9qqKNy/1X7mC+JfmCd43kgTiAfi9RmOoty0n+OJ
X-Gm-Gg: AZFdTZduPZleI3+X2kZ4PP3+ZDboTdo6SMkgocRC0Np+KcQWMojGp316ACTm3fMsC6u
	ZGtjbWrqk3sjCiBxYwrkhFMX8pWTGURNEJoHVWG1rsXhfMkdsU6V+OCdai3NB8eAtvAQGy8M+/8
	DJxB7w1HLkQv4KZIxXdDKWMM4xonae5+UliYl/HFUw8LKZ8kZyAXwg8LfjtvwqIVFiv8o6zHE8C
	6jXGjgdCPlzzs+JpM/S5LPERNKbj3t6Z+KyGz5bDQ890k32GYrNyW1sTthrjx4lT2G/SR3BpVE1
	cpNt2OGIpg/mgnr7cpU/1RMNx8LPduitvXM17nCvSQEA3od6cjYz4CUXdW1PWuIPLuZUGI4AFzP
	TygPp1CC0iNRvifCO7XkLNhW5IuhH79FBCWB3BoGPxQ1+OToJQ5jefqUYUa/WjzrPoHcbnjbKQv
	ee7z6iyOB5mQ1CtInmAHme7TQBDZc4L0JhK0CmRpTIXD8joZfOhu8/916S0cW6QiopepJbXj+ig
	e/uIJsurW/rCUGmJfaqng7+F7brwr6lXmg2eHMuYoL5TZQf9XvymuCT+LEcXgezX2B9VmHhTl64
	J4aDWCK/fgZgzmy/8P5XIlDb6/1nceLAaWyk2yBl9JNVePtVM+sbIkHQ3SxV7j2RDuZQd4fy83t
	PU4wnH7xkwtpp1IESXXsxxchYf6RDirl9p2A/OJFh/+BxhltMYCAHhtXlcxnf7hsfxUr4z90CYu
	976SVrG8/i97Mj080syUAIxGVyn30l9HElJIgoQbEj
X-Received: by 2002:a05:7023:ccf:20b0:1b4:fa58:9d8 with SMTP id a92af1059eb24-1b621bb05d1mr899595c88.20.1797070071050;
        Sat, 12 Dec 2026 02:07:51 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:07:50 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Andrew Lunn <andrew@lunn.ch>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Simon Horman <horms@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Takashi Iwai <tiwai@suse.de>,
	Len Bao <len.bao@gmx.us>,
	Ruoyu Wang <ruoyuw560@gmail.com>,
	=?UTF-8?q?C=C3=A1ssio=20Gabriel?= <cassiogabrielcontato@gmail.com>,
	Jude Gyimah <jude.gyimah87@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Arnd Bergmann <arnd@arndb.de>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Zhao Dongdong <zhaodongdong@kylinos.cn>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	linux-doc@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	cocci@inria.fr,
	linux-parisc@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Julia Lawall <Julia.Lawall@inria.fr>,
	Nicolas Palix <nicolas.palix@imag.fr>,
	Paolo Abeni <pabeni@redhat.com>,
	Vinod Koul <vkoul@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Subject: [PATCH 30/30] Input: remove gameport framework
Date: Sat, 12 Dec 2026 02:02:35 -0800
Message-ID: <20261212100235.42454-31-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212100235.42454-1-enelsonmoore@gmail.com>
References: <20261212100235.42454-1-enelsonmoore@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The gameport is an ISA-era analog controller/joystick port which last
appeared on sound cards in the early 2000s. Its analog nature causes
issues with accuracy and calibration which were bothersome even in its
heyday, and it is unlikely that many people are choosing to use it over
a modern controller. Furthermore, gameport to USB adapters are
available which do not require specialized drivers.

Now that all gameport drivers have been removed from the kernel, remove
the gameport framework.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/input/gameport-programming.rst  | 233 -----
 Documentation/input/input_kapi.rst            |   1 -
 MAINTAINERS                                   |   1 -
 drivers/Makefile                              |   1 -
 drivers/input/Kconfig                         |   2 -
 drivers/input/gameport/Kconfig                |  22 -
 drivers/input/gameport/Makefile               |   8 -
 drivers/input/gameport/gameport.c             | 887 ------------------
 include/linux/gameport.h                      | 209 -----
 .../tests/unsigned_lesser_than_zero.cocci     |   2 +-
 10 files changed, 1 insertion(+), 1365 deletions(-)
 delete mode 100644 Documentation/input/gameport-programming.rst
 delete mode 100644 drivers/input/gameport/Kconfig
 delete mode 100644 drivers/input/gameport/Makefile
 delete mode 100644 drivers/input/gameport/gameport.c
 delete mode 100644 include/linux/gameport.h

diff --git a/Documentation/input/gameport-programming.rst b/Documentation/input/gameport-programming.rst
deleted file mode 100644
index 7d7063ad0f9f..000000000000
--- a/Documentation/input/gameport-programming.rst
+++ /dev/null
@@ -1,233 +0,0 @@
-~~~~~~~~~~~~~~~~~~~~~~~~~~~~
-Programming gameport drivers
-~~~~~~~~~~~~~~~~~~~~~~~~~~~~
-
-A basic classic gameport
-~~~~~~~~~~~~~~~~~~~~~~~~
-
-If the gameport doesn't provide more than the inb()/outb() functionality,
-the code needed to register it with the joystick drivers is simple::
-
-	struct gameport gameport;
-
-	gameport.io = MY_IO_ADDRESS;
-	gameport_register_port(&gameport);
-
-Make sure struct gameport is initialized to 0 in all other fields. The
-gameport generic code will take care of the rest.
-
-If your hardware supports more than one io address, and your driver can
-choose which one to program the hardware to, starting from the more exotic
-addresses is preferred, because the likelihood of clashing with the standard
-0x201 address is smaller.
-
-E.g. if your driver supports addresses 0x200, 0x208, 0x210 and 0x218, then
-0x218 would be the address of first choice.
-
-If your hardware supports a gameport address that is not mapped to ISA io
-space (is above 0x1000), use that one, and don't map the ISA mirror.
-
-Also, always request_region() on the whole io space occupied by the
-gameport. Although only one ioport is really used, the gameport usually
-occupies from one to sixteen addresses in the io space.
-
-Please also consider enabling the gameport on the card in the ->open()
-callback if the io is mapped to ISA space - this way it'll occupy the io
-space only when something really is using it. Disable it again in the
-->close() callback. You also can select the io address in the ->open()
-callback, so that it doesn't fail if some of the possible addresses are
-already occupied by other gameports.
-
-Memory mapped gameport
-~~~~~~~~~~~~~~~~~~~~~~
-
-When a gameport can be accessed through MMIO, this way is preferred, because
-it is faster, allowing more reads per second. Registering such a gameport
-isn't as easy as a basic IO one, but not so much complex::
-
-	struct gameport gameport;
-
-	void my_trigger(struct gameport *gameport)
-	{
-		my_mmio = 0xff;
-	}
-
-	unsigned char my_read(struct gameport *gameport)
-	{
-		return my_mmio;
-	}
-
-	gameport.read = my_read;
-	gameport.trigger = my_trigger;
-	gameport_register_port(&gameport);
-
-.. _gameport_pgm_cooked_mode:
-
-Cooked mode gameport
-~~~~~~~~~~~~~~~~~~~~
-
-There are gameports that can report the axis values as numbers, that means
-the driver doesn't have to measure them the old way - an ADC is built into
-the gameport. To register a cooked gameport::
-
-	struct gameport gameport;
-
-	int my_cooked_read(struct gameport *gameport, int *axes, int *buttons)
-	{
-		int i;
-
-		for (i = 0; i < 4; i++)
-			axes[i] = my_mmio[i];
-		buttons[0] = my_mmio[4];
-	}
-
-	int my_open(struct gameport *gameport, int mode)
-	{
-		return -(mode != GAMEPORT_MODE_COOKED);
-	}
-
-	gameport.cooked_read = my_cooked_read;
-	gameport.open = my_open;
-	gameport.fuzz = 8;
-	gameport_register_port(&gameport);
-
-The only confusing thing here is the fuzz value. Best determined by
-experimentation, it is the amount of noise in the ADC data. Perfect
-gameports can set this to zero, most common have fuzz between 8 and 32.
-See analog.c and input.c for handling of fuzz - the fuzz value determines
-the size of a gaussian filter window that is used to eliminate the noise
-in the data.
-
-More complex gameports
-~~~~~~~~~~~~~~~~~~~~~~
-
-Gameports can support both raw and cooked modes. In that case combine either
-examples 1+2 or 1+3. Gameports can support internal calibration - see below,
-and also lightning.c and analog.c on how that works. If your driver supports
-more than one gameport instance simultaneously, use the ->private member of
-the gameport struct to point to your data.
-
-Unregistering a gameport
-~~~~~~~~~~~~~~~~~~~~~~~~
-
-Simple::
-
-    gameport_unregister_port(&gameport);
-
-The gameport structure
-~~~~~~~~~~~~~~~~~~~~~~
-
-::
-
-    struct gameport {
-
-	void *port_data;
-
-A private pointer for free use in the gameport driver. (Not the joystick
-driver!)
-
-::
-
-	char name[32];
-
-Driver's name as set by driver calling gameport_set_name(). Informational
-purpose only.
-
-::
-
-	char phys[32];
-
-gameport's physical name/description as set by driver calling gameport_set_phys().
-Informational purpose only.
-
-::
-
-	int io;
-
-I/O address for use with raw mode. You have to either set this, or ->read()
-to some value if your gameport supports raw mode.
-
-::
-
-	int speed;
-
-Raw mode speed of the gameport reads in thousands of reads per second.
-
-::
-
-	int fuzz;
-
-If the gameport supports cooked mode, this should be set to a value that
-represents the amount of noise in the data. See
-:ref:`gameport_pgm_cooked_mode`.
-
-::
-
-	void (*trigger)(struct gameport *);
-
-Trigger. This function should trigger the ns558 oneshots. If set to NULL,
-outb(0xff, io) will be used.
-
-::
-
-	unsigned char (*read)(struct gameport *);
-
-Read the buttons and ns558 oneshot bits. If set to NULL, inb(io) will be
-used instead.
-
-::
-
-	int (*cooked_read)(struct gameport *, int *axes, int *buttons);
-
-If the gameport supports cooked mode, it should point this to its cooked
-read function. It should fill axes[0..3] with four values of the joystick axes
-and buttons[0] with four bits representing the buttons.
-
-::
-
-	int (*calibrate)(struct gameport *, int *axes, int *max);
-
-Function for calibrating the ADC hardware. When called, axes[0..3] should be
-pre-filled by cooked data by the caller, max[0..3] should be pre-filled with
-expected maximums for each axis. The calibrate() function should set the
-sensitivity of the ADC hardware so that the maximums fit in its range and
-recompute the axes[] values to match the new sensitivity or re-read them from
-the hardware so that they give valid values.
-
-::
-
-	int (*open)(struct gameport *, int mode);
-
-Open() serves two purposes. First a driver either opens the port in raw or
-in cooked mode, the open() callback can decide which modes are supported.
-Second, resource allocation can happen here. The port can also be enabled
-here. Prior to this call, other fields of the gameport struct (namely the io
-member) need not to be valid.
-
-::
-
-	void (*close)(struct gameport *);
-
-Close() should free the resources allocated by open, possibly disabling the
-gameport.
-
-::
-
-	struct timer_list poll_timer;
-	unsigned int poll_interval;     /* in msecs */
-	spinlock_t timer_lock;
-	unsigned int poll_cnt;
-	void (*poll_handler)(struct gameport *);
-	struct gameport *parent, *child;
-	struct gameport_driver *drv;
-	struct mutex drv_mutex;		/* protects serio->drv so attributes can pin driver */
-	struct device dev;
-	struct list_head node;
-
-For internal use by the gameport layer.
-
-::
-
-    };
-
-Enjoy!
diff --git a/Documentation/input/input_kapi.rst b/Documentation/input/input_kapi.rst
index 9937522daa9b..fcc4eed68f93 100644
--- a/Documentation/input/input_kapi.rst
+++ b/Documentation/input/input_kapi.rst
@@ -10,5 +10,4 @@ Linux Input Subsystem kernel API
    :numbered:
 
    input-programming
-   gameport-programming
    notifier
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..614a70c0dd89 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13208,7 +13208,6 @@ F:	Documentation/devicetree/bindings/serio/
 F:	Documentation/input/
 F:	drivers/input/
 F:	include/dt-bindings/input/
-F:	include/linux/gameport.h
 F:	include/linux/i8042.h
 F:	include/linux/input.h
 F:	include/linux/input/
diff --git a/drivers/Makefile b/drivers/Makefile
index 0841ea851847..56706cb3f29a 100644
--- a/drivers/Makefile
+++ b/drivers/Makefile
@@ -110,7 +110,6 @@ obj-$(CONFIG_PCI)		+= usb/
 obj-$(CONFIG_USB_GADGET)	+= usb/
 obj-$(CONFIG_OF)		+= usb/
 obj-$(CONFIG_SERIO)		+= input/serio/
-obj-$(CONFIG_GAMEPORT)		+= input/gameport/
 obj-$(CONFIG_INPUT)		+= input/
 obj-$(CONFIG_RTC_LIB)		+= rtc/
 obj-y				+= i2c/ i3c/ media/
diff --git a/drivers/input/Kconfig b/drivers/input/Kconfig
index 88ecdf5218ee..bac874ece85b 100644
--- a/drivers/input/Kconfig
+++ b/drivers/input/Kconfig
@@ -196,8 +196,6 @@ menu "Hardware I/O ports"
 
 source "drivers/input/serio/Kconfig"
 
-source "drivers/input/gameport/Kconfig"
-
 endmenu
 
 endmenu
diff --git a/drivers/input/gameport/Kconfig b/drivers/input/gameport/Kconfig
deleted file mode 100644
index 2c2a6da8ee5b..000000000000
--- a/drivers/input/gameport/Kconfig
+++ /dev/null
@@ -1,22 +0,0 @@
-# SPDX-License-Identifier: GPL-2.0-only
-#
-# Gameport configuration
-#
-config GAMEPORT
-	tristate "Gameport support"
-	depends on !UML
-	help
-	  Gameport support is for the standard 15-pin PC gameport. If you
-	  have a joystick, gamepad, gameport card, a soundcard with a gameport
-	  or anything else that uses the gameport, say Y or M here and also to
-	  at least one of the hardware specific drivers.
-
-	  For Ensoniq AudioPCI (ES1370), AudioPCI 97 (ES1371), ESS Solo1,
-	  S3 SonicVibes, Trident 4DWave, SiS7018, and ALi 5451 gameport
-	  support is provided by the sound drivers, so you won't need any
-	  from the below listed modules. You still need to say Y here.
-
-	  If unsure, say Y.
-
-	  To compile this driver as a module, choose M here: the
-	  module will be called gameport.
diff --git a/drivers/input/gameport/Makefile b/drivers/input/gameport/Makefile
deleted file mode 100644
index 1b3222b104b5..000000000000
--- a/drivers/input/gameport/Makefile
+++ /dev/null
@@ -1,8 +0,0 @@
-# SPDX-License-Identifier: GPL-2.0
-#
-# Makefile for the gameport drivers.
-#
-
-# Each configuration option enables a list of files.
-
-obj-$(CONFIG_GAMEPORT)		+= gameport.o
diff --git a/drivers/input/gameport/gameport.c b/drivers/input/gameport/gameport.c
deleted file mode 100644
index 9707b155bc94..000000000000
--- a/drivers/input/gameport/gameport.c
+++ /dev/null
@@ -1,887 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * Generic gameport layer
- *
- * Copyright (c) 1999-2002 Vojtech Pavlik
- * Copyright (c) 2005 Dmitry Torokhov
- */
-
-
-#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
-
-#include <linux/export.h>
-#include <linux/stddef.h>
-#include <linux/module.h>
-#include <linux/io.h>
-#include <linux/ioport.h>
-#include <linux/init.h>
-#include <linux/gameport.h>
-#include <linux/slab.h>
-#include <linux/delay.h>
-#include <linux/workqueue.h>
-#include <linux/sched.h>	/* HZ */
-#include <linux/mutex.h>
-#include <linux/timekeeping.h>
-
-MODULE_AUTHOR("Vojtech Pavlik <vojtech@ucw.cz>");
-MODULE_DESCRIPTION("Generic gameport layer");
-MODULE_LICENSE("GPL");
-
-static bool use_ktime = true;
-module_param(use_ktime, bool, 0400);
-MODULE_PARM_DESC(use_ktime, "Use ktime for measuring I/O speed");
-
-/*
- * gameport_mutex protects entire gameport subsystem and is taken
- * every time gameport port or driver registrered or unregistered.
- */
-static DEFINE_MUTEX(gameport_mutex);
-
-static LIST_HEAD(gameport_list);
-
-static const struct bus_type gameport_bus;
-
-static void gameport_add_port(struct gameport *gameport);
-static void gameport_attach_driver(struct gameport_driver *drv);
-static void gameport_reconnect_port(struct gameport *gameport);
-static void gameport_disconnect_port(struct gameport *gameport);
-
-#if defined(__i386__)
-
-#include <linux/i8253.h>
-
-#define DELTA(x,y)      ((y)-(x)+((y)<(x)?1193182/HZ:0))
-#define GET_TIME(x)     do { x = get_time_pit(); } while (0)
-
-static unsigned int get_time_pit(void)
-{
-	unsigned long flags;
-	unsigned int count;
-
-	raw_spin_lock_irqsave(&i8253_lock, flags);
-	outb_p(0x00, 0x43);
-	count = inb_p(0x40);
-	count |= inb_p(0x40) << 8;
-	raw_spin_unlock_irqrestore(&i8253_lock, flags);
-
-	return count;
-}
-
-#endif
-
-
-
-/*
- * gameport_measure_speed() measures the gameport i/o speed.
- */
-
-static int gameport_measure_speed(struct gameport *gameport)
-{
-	unsigned int i, t, tx;
-	u64 t1, t2, t3;
-	unsigned long flags;
-
-	if (gameport_open(gameport, NULL, GAMEPORT_MODE_RAW))
-		return 0;
-
-	tx = ~0;
-
-	for (i = 0; i < 50; i++) {
-		local_irq_save(flags);
-		t1 = ktime_get_ns();
-		for (t = 0; t < 50; t++)
-			gameport_read(gameport);
-		t2 = ktime_get_ns();
-		t3 = ktime_get_ns();
-		local_irq_restore(flags);
-		udelay(i * 10);
-		t = (t2 - t1) - (t3 - t2);
-		if (t < tx)
-			tx = t;
-	}
-
-	gameport_close(gameport);
-	t = 1000000 * 50;
-	if (tx)
-		t /= tx;
-	return t;
-}
-
-static int old_gameport_measure_speed(struct gameport *gameport)
-{
-#if defined(__i386__)
-
-	unsigned int i, t, t1, t2, t3, tx;
-	unsigned long flags;
-
-	if (gameport_open(gameport, NULL, GAMEPORT_MODE_RAW))
-		return 0;
-
-	tx = 1 << 30;
-
-	for(i = 0; i < 50; i++) {
-		local_irq_save(flags);
-		GET_TIME(t1);
-		for (t = 0; t < 50; t++) gameport_read(gameport);
-		GET_TIME(t2);
-		GET_TIME(t3);
-		local_irq_restore(flags);
-		udelay(i * 10);
-		if ((t = DELTA(t2,t1) - DELTA(t3,t2)) < tx) tx = t;
-	}
-
-	gameport_close(gameport);
-	return 59659 / (tx < 1 ? 1 : tx);
-
-#elif defined (__x86_64__)
-
-	unsigned int i, t;
-	unsigned long tx, t1, t2, flags;
-
-	if (gameport_open(gameport, NULL, GAMEPORT_MODE_RAW))
-		return 0;
-
-	tx = 1 << 30;
-
-	for(i = 0; i < 50; i++) {
-		local_irq_save(flags);
-		t1 = rdtsc();
-		for (t = 0; t < 50; t++) gameport_read(gameport);
-		t2 = rdtsc();
-		local_irq_restore(flags);
-		udelay(i * 10);
-		if (t2 - t1 < tx) tx = t2 - t1;
-	}
-
-	gameport_close(gameport);
-	return (this_cpu_read(cpu_info.loops_per_jiffy) *
-		(unsigned long)HZ / (1000 / 50)) / (tx < 1 ? 1 : tx);
-
-#else
-
-	unsigned int j, t = 0;
-
-	if (gameport_open(gameport, NULL, GAMEPORT_MODE_RAW))
-		return 0;
-
-	j = jiffies; while (j == jiffies);
-	j = jiffies; while (j == jiffies) { t++; gameport_read(gameport); }
-
-	gameport_close(gameport);
-	return t * HZ / 1000;
-
-#endif
-}
-
-void gameport_start_polling(struct gameport *gameport)
-{
-	spin_lock(&gameport->timer_lock);
-
-	if (!gameport->poll_cnt++) {
-		BUG_ON(!gameport->poll_handler);
-		BUG_ON(!gameport->poll_interval);
-		mod_timer(&gameport->poll_timer, jiffies + msecs_to_jiffies(gameport->poll_interval));
-	}
-
-	spin_unlock(&gameport->timer_lock);
-}
-EXPORT_SYMBOL(gameport_start_polling);
-
-void gameport_stop_polling(struct gameport *gameport)
-{
-	spin_lock(&gameport->timer_lock);
-
-	if (!--gameport->poll_cnt)
-		timer_delete(&gameport->poll_timer);
-
-	spin_unlock(&gameport->timer_lock);
-}
-EXPORT_SYMBOL(gameport_stop_polling);
-
-static void gameport_run_poll_handler(struct timer_list *t)
-{
-	struct gameport *gameport = timer_container_of(gameport, t,
-						       poll_timer);
-
-	gameport->poll_handler(gameport);
-	if (gameport->poll_cnt)
-		mod_timer(&gameport->poll_timer, jiffies + msecs_to_jiffies(gameport->poll_interval));
-}
-
-/*
- * Basic gameport -> driver core mappings
- */
-
-static int gameport_bind_driver(struct gameport *gameport, struct gameport_driver *drv)
-{
-	int error;
-
-	gameport->dev.driver = &drv->driver;
-	if (drv->connect(gameport, drv)) {
-		gameport->dev.driver = NULL;
-		return -ENODEV;
-	}
-
-	error = device_bind_driver(&gameport->dev);
-	if (error) {
-		dev_warn(&gameport->dev,
-			 "device_bind_driver() failed for %s (%s) and %s, error: %d\n",
-			gameport->phys, gameport->name,
-			drv->description, error);
-		drv->disconnect(gameport);
-		gameport->dev.driver = NULL;
-		return error;
-	}
-
-	return 0;
-}
-
-static void gameport_find_driver(struct gameport *gameport)
-{
-	int error;
-
-	error = device_attach(&gameport->dev);
-	if (error < 0)
-		dev_warn(&gameport->dev,
-			 "device_attach() failed for %s (%s), error: %d\n",
-			 gameport->phys, gameport->name, error);
-}
-
-
-/*
- * Gameport event processing.
- */
-
-enum gameport_event_type {
-	GAMEPORT_REGISTER_PORT,
-	GAMEPORT_ATTACH_DRIVER,
-};
-
-struct gameport_event {
-	enum gameport_event_type type;
-	void *object;
-	struct module *owner;
-	struct list_head node;
-};
-
-static DEFINE_SPINLOCK(gameport_event_lock);	/* protects gameport_event_list */
-static LIST_HEAD(gameport_event_list);
-
-static struct gameport_event *gameport_get_event(void)
-{
-	struct gameport_event *event = NULL;
-	unsigned long flags;
-
-	spin_lock_irqsave(&gameport_event_lock, flags);
-
-	if (!list_empty(&gameport_event_list)) {
-		event = list_first_entry(&gameport_event_list,
-					 struct gameport_event, node);
-		list_del_init(&event->node);
-	}
-
-	spin_unlock_irqrestore(&gameport_event_lock, flags);
-	return event;
-}
-
-static void gameport_free_event(struct gameport_event *event)
-{
-	module_put(event->owner);
-	kfree(event);
-}
-
-static void gameport_remove_duplicate_events(struct gameport_event *event)
-{
-	struct gameport_event *e, *next;
-	unsigned long flags;
-
-	spin_lock_irqsave(&gameport_event_lock, flags);
-
-	list_for_each_entry_safe(e, next, &gameport_event_list, node) {
-		if (event->object == e->object) {
-			/*
-			 * If this event is of different type we should not
-			 * look further - we only suppress duplicate events
-			 * that were sent back-to-back.
-			 */
-			if (event->type != e->type)
-				break;
-
-			list_del_init(&e->node);
-			gameport_free_event(e);
-		}
-	}
-
-	spin_unlock_irqrestore(&gameport_event_lock, flags);
-}
-
-
-static void gameport_handle_events(struct work_struct *work)
-{
-	struct gameport_event *event;
-
-	mutex_lock(&gameport_mutex);
-
-	/*
-	 * Note that we handle only one event here to give swsusp
-	 * a chance to freeze kgameportd thread. Gameport events
-	 * should be pretty rare so we are not concerned about
-	 * taking performance hit.
-	 */
-	if ((event = gameport_get_event())) {
-
-		switch (event->type) {
-
-		case GAMEPORT_REGISTER_PORT:
-			gameport_add_port(event->object);
-			break;
-
-		case GAMEPORT_ATTACH_DRIVER:
-			gameport_attach_driver(event->object);
-			break;
-		}
-
-		gameport_remove_duplicate_events(event);
-		gameport_free_event(event);
-	}
-
-	mutex_unlock(&gameport_mutex);
-}
-
-static DECLARE_WORK(gameport_event_work, gameport_handle_events);
-
-static int gameport_queue_event(void *object, struct module *owner,
-				enum gameport_event_type event_type)
-{
-	unsigned long flags;
-	struct gameport_event *event;
-	int retval = 0;
-
-	spin_lock_irqsave(&gameport_event_lock, flags);
-
-	/*
-	 * Scan event list for the other events for the same gameport port,
-	 * starting with the most recent one. If event is the same we
-	 * do not need add new one. If event is of different type we
-	 * need to add this event and should not look further because
-	 * we need to preserve sequence of distinct events.
-	 */
-	list_for_each_entry_reverse(event, &gameport_event_list, node) {
-		if (event->object == object) {
-			if (event->type == event_type)
-				goto out;
-			break;
-		}
-	}
-
-	event = kmalloc_obj(*event, GFP_ATOMIC);
-	if (!event) {
-		pr_err("Not enough memory to queue event %d\n", event_type);
-		retval = -ENOMEM;
-		goto out;
-	}
-
-	if (!try_module_get(owner)) {
-		pr_warn("Can't get module reference, dropping event %d\n",
-			event_type);
-		kfree(event);
-		retval = -EINVAL;
-		goto out;
-	}
-
-	event->type = event_type;
-	event->object = object;
-	event->owner = owner;
-
-	list_add_tail(&event->node, &gameport_event_list);
-	queue_work(system_long_wq, &gameport_event_work);
-
-out:
-	spin_unlock_irqrestore(&gameport_event_lock, flags);
-	return retval;
-}
-
-/*
- * Remove all events that have been submitted for a given object,
- * be it a gameport port or a driver.
- */
-static void gameport_remove_pending_events(void *object)
-{
-	struct gameport_event *event, *next;
-	unsigned long flags;
-
-	spin_lock_irqsave(&gameport_event_lock, flags);
-
-	list_for_each_entry_safe(event, next, &gameport_event_list, node) {
-		if (event->object == object) {
-			list_del_init(&event->node);
-			gameport_free_event(event);
-		}
-	}
-
-	spin_unlock_irqrestore(&gameport_event_lock, flags);
-}
-
-/*
- * Destroy child gameport port (if any) that has not been fully registered yet.
- *
- * Note that we rely on the fact that port can have only one child and therefore
- * only one child registration request can be pending. Additionally, children
- * are registered by driver's connect() handler so there can't be a grandchild
- * pending registration together with a child.
- */
-static struct gameport *gameport_get_pending_child(struct gameport *parent)
-{
-	struct gameport_event *event;
-	struct gameport *gameport, *child = NULL;
-	unsigned long flags;
-
-	spin_lock_irqsave(&gameport_event_lock, flags);
-
-	list_for_each_entry(event, &gameport_event_list, node) {
-		if (event->type == GAMEPORT_REGISTER_PORT) {
-			gameport = event->object;
-			if (gameport->parent == parent) {
-				child = gameport;
-				break;
-			}
-		}
-	}
-
-	spin_unlock_irqrestore(&gameport_event_lock, flags);
-	return child;
-}
-
-/*
- * Gameport port operations
- */
-
-static ssize_t gameport_description_show(struct device *dev, struct device_attribute *attr, char *buf)
-{
-	struct gameport *gameport = to_gameport_port(dev);
-
-	return sprintf(buf, "%s\n", gameport->name);
-}
-static DEVICE_ATTR(description, S_IRUGO, gameport_description_show, NULL);
-
-static ssize_t drvctl_store(struct device *dev, struct device_attribute *attr, const char *buf, size_t count)
-{
-	struct gameport *gameport = to_gameport_port(dev);
-	struct device_driver *drv;
-	int error;
-
-	error = mutex_lock_interruptible(&gameport_mutex);
-	if (error)
-		return error;
-
-	if (!strncmp(buf, "none", count)) {
-		gameport_disconnect_port(gameport);
-	} else if (!strncmp(buf, "reconnect", count)) {
-		gameport_reconnect_port(gameport);
-	} else if (!strncmp(buf, "rescan", count)) {
-		gameport_disconnect_port(gameport);
-		gameport_find_driver(gameport);
-	} else if ((drv = driver_find(buf, &gameport_bus)) != NULL) {
-		gameport_disconnect_port(gameport);
-		error = gameport_bind_driver(gameport, to_gameport_driver(drv));
-	} else {
-		error = -EINVAL;
-	}
-
-	mutex_unlock(&gameport_mutex);
-
-	return error ? error : count;
-}
-static DEVICE_ATTR_WO(drvctl);
-
-static struct attribute *gameport_device_attrs[] = {
-	&dev_attr_description.attr,
-	&dev_attr_drvctl.attr,
-	NULL,
-};
-ATTRIBUTE_GROUPS(gameport_device);
-
-static void gameport_release_port(struct device *dev)
-{
-	struct gameport *gameport = to_gameport_port(dev);
-
-	kfree(gameport);
-	module_put(THIS_MODULE);
-}
-
-void gameport_set_phys(struct gameport *gameport, const char *fmt, ...)
-{
-	va_list args;
-
-	va_start(args, fmt);
-	vsnprintf(gameport->phys, sizeof(gameport->phys), fmt, args);
-	va_end(args);
-}
-EXPORT_SYMBOL(gameport_set_phys);
-
-static void gameport_default_trigger(struct gameport *gameport)
-{
-#ifdef CONFIG_HAS_IOPORT
-	outb(0xff, gameport->io);
-#endif
-}
-
-static unsigned char gameport_default_read(struct gameport *gameport)
-{
-#ifdef CONFIG_HAS_IOPORT
-	return inb(gameport->io);
-#else
-	return 0xff;
-#endif
-}
-
-static void gameport_setup_default_handlers(struct gameport *gameport)
-{
-	if ((!gameport->trigger || !gameport->read) &&
-	    !IS_ENABLED(CONFIG_HAS_IOPORT))
-		dev_err(&gameport->dev,
-			"I/O port access is required for %s (%s) but is not available\n",
-			gameport->phys, gameport->name);
-
-	if (!gameport->trigger)
-		gameport->trigger = gameport_default_trigger;
-	if (!gameport->read)
-		gameport->read = gameport_default_read;
-}
-
-/*
- * Prepare gameport port for registration.
- */
-static void gameport_init_port(struct gameport *gameport)
-{
-	static atomic_t gameport_no = ATOMIC_INIT(-1);
-
-	__module_get(THIS_MODULE);
-
-	mutex_init(&gameport->drv_mutex);
-	device_initialize(&gameport->dev);
-	dev_set_name(&gameport->dev, "gameport%lu",
-			(unsigned long)atomic_inc_return(&gameport_no));
-	gameport->dev.bus = &gameport_bus;
-	gameport->dev.release = gameport_release_port;
-	if (gameport->parent)
-		gameport->dev.parent = &gameport->parent->dev;
-
-	gameport_setup_default_handlers(gameport);
-	INIT_LIST_HEAD(&gameport->node);
-	spin_lock_init(&gameport->timer_lock);
-	timer_setup(&gameport->poll_timer, gameport_run_poll_handler, 0);
-}
-
-/*
- * Complete gameport port registration.
- * Driver core will attempt to find appropriate driver for the port.
- */
-static void gameport_add_port(struct gameport *gameport)
-{
-	int error;
-
-	if (gameport->parent)
-		gameport->parent->child = gameport;
-
-	gameport->speed = use_ktime ?
-		gameport_measure_speed(gameport) :
-		old_gameport_measure_speed(gameport);
-
-	list_add_tail(&gameport->node, &gameport_list);
-
-	if (gameport->io)
-		dev_info(&gameport->dev, "%s is %s, io %#x, speed %dkHz\n",
-			 gameport->name, gameport->phys, gameport->io, gameport->speed);
-	else
-		dev_info(&gameport->dev, "%s is %s, speed %dkHz\n",
-			gameport->name, gameport->phys, gameport->speed);
-
-	error = device_add(&gameport->dev);
-	if (error)
-		dev_err(&gameport->dev,
-			"device_add() failed for %s (%s), error: %d\n",
-			gameport->phys, gameport->name, error);
-}
-
-/*
- * gameport_destroy_port() completes deregistration process and removes
- * port from the system
- */
-static void gameport_destroy_port(struct gameport *gameport)
-{
-	struct gameport *child;
-
-	child = gameport_get_pending_child(gameport);
-	if (child) {
-		gameport_remove_pending_events(child);
-		put_device(&child->dev);
-	}
-
-	if (gameport->parent) {
-		gameport->parent->child = NULL;
-		gameport->parent = NULL;
-	}
-
-	if (device_is_registered(&gameport->dev))
-		device_del(&gameport->dev);
-
-	list_del_init(&gameport->node);
-
-	gameport_remove_pending_events(gameport);
-	put_device(&gameport->dev);
-}
-
-/*
- * Reconnect gameport port and all its children (re-initialize attached devices)
- */
-static void gameport_reconnect_port(struct gameport *gameport)
-{
-	do {
-		if (!gameport->drv || !gameport->drv->reconnect || gameport->drv->reconnect(gameport)) {
-			gameport_disconnect_port(gameport);
-			gameport_find_driver(gameport);
-			/* Ok, old children are now gone, we are done */
-			break;
-		}
-		gameport = gameport->child;
-	} while (gameport);
-}
-
-/*
- * gameport_disconnect_port() unbinds a port from its driver. As a side effect
- * all child ports are unbound and destroyed.
- */
-static void gameport_disconnect_port(struct gameport *gameport)
-{
-	struct gameport *s, *parent;
-
-	if (gameport->child) {
-		/*
-		 * Children ports should be disconnected and destroyed
-		 * first, staring with the leaf one, since we don't want
-		 * to do recursion
-		 */
-		for (s = gameport; s->child; s = s->child)
-			/* empty */;
-
-		do {
-			parent = s->parent;
-
-			device_release_driver(&s->dev);
-			gameport_destroy_port(s);
-		} while ((s = parent) != gameport);
-	}
-
-	/*
-	 * Ok, no children left, now disconnect this port
-	 */
-	device_release_driver(&gameport->dev);
-}
-
-/*
- * Submits register request to kgameportd for subsequent execution.
- * Note that port registration is always asynchronous.
- */
-void __gameport_register_port(struct gameport *gameport, struct module *owner)
-{
-	gameport_init_port(gameport);
-	gameport_queue_event(gameport, owner, GAMEPORT_REGISTER_PORT);
-}
-EXPORT_SYMBOL(__gameport_register_port);
-
-/*
- * Synchronously unregisters gameport port.
- */
-void gameport_unregister_port(struct gameport *gameport)
-{
-	mutex_lock(&gameport_mutex);
-	gameport_disconnect_port(gameport);
-	gameport_destroy_port(gameport);
-	mutex_unlock(&gameport_mutex);
-}
-EXPORT_SYMBOL(gameport_unregister_port);
-
-
-/*
- * Gameport driver operations
- */
-
-static ssize_t description_show(struct device_driver *drv, char *buf)
-{
-	struct gameport_driver *driver = to_gameport_driver(drv);
-	return sprintf(buf, "%s\n", driver->description ? driver->description : "(none)");
-}
-static DRIVER_ATTR_RO(description);
-
-static struct attribute *gameport_driver_attrs[] = {
-	&driver_attr_description.attr,
-	NULL
-};
-ATTRIBUTE_GROUPS(gameport_driver);
-
-static int gameport_driver_probe(struct device *dev)
-{
-	struct gameport *gameport = to_gameport_port(dev);
-	struct gameport_driver *drv = to_gameport_driver(dev->driver);
-
-	drv->connect(gameport, drv);
-	return gameport->drv ? 0 : -ENODEV;
-}
-
-static void gameport_driver_remove(struct device *dev)
-{
-	struct gameport *gameport = to_gameport_port(dev);
-	struct gameport_driver *drv = to_gameport_driver(dev->driver);
-
-	drv->disconnect(gameport);
-}
-
-static void gameport_attach_driver(struct gameport_driver *drv)
-{
-	int error;
-
-	error = driver_attach(&drv->driver);
-	if (error)
-		pr_err("driver_attach() failed for %s, error: %d\n",
-			drv->driver.name, error);
-}
-
-int __gameport_register_driver(struct gameport_driver *drv, struct module *owner,
-				const char *mod_name)
-{
-	int error;
-
-	drv->driver.bus = &gameport_bus;
-	drv->driver.owner = owner;
-	drv->driver.mod_name = mod_name;
-
-	/*
-	 * Temporarily disable automatic binding because probing
-	 * takes long time and we are better off doing it in kgameportd
-	 */
-	drv->ignore = true;
-
-	error = driver_register(&drv->driver);
-	if (error) {
-		pr_err("driver_register() failed for %s, error: %d\n",
-			drv->driver.name, error);
-		return error;
-	}
-
-	/*
-	 * Reset ignore flag and let kgameportd bind the driver to free ports
-	 */
-	drv->ignore = false;
-	error = gameport_queue_event(drv, NULL, GAMEPORT_ATTACH_DRIVER);
-	if (error) {
-		driver_unregister(&drv->driver);
-		return error;
-	}
-
-	return 0;
-}
-EXPORT_SYMBOL(__gameport_register_driver);
-
-void gameport_unregister_driver(struct gameport_driver *drv)
-{
-	struct gameport *gameport;
-
-	mutex_lock(&gameport_mutex);
-
-	drv->ignore = true;	/* so gameport_find_driver ignores it */
-	gameport_remove_pending_events(drv);
-
-start_over:
-	list_for_each_entry(gameport, &gameport_list, node) {
-		if (gameport->drv == drv) {
-			gameport_disconnect_port(gameport);
-			gameport_find_driver(gameport);
-			/* we could've deleted some ports, restart */
-			goto start_over;
-		}
-	}
-
-	driver_unregister(&drv->driver);
-
-	mutex_unlock(&gameport_mutex);
-}
-EXPORT_SYMBOL(gameport_unregister_driver);
-
-static int gameport_bus_match(struct device *dev, const struct device_driver *drv)
-{
-	const struct gameport_driver *gameport_drv = to_gameport_driver(drv);
-
-	return !gameport_drv->ignore;
-}
-
-static const struct bus_type gameport_bus = {
-	.name		= "gameport",
-	.dev_groups	= gameport_device_groups,
-	.drv_groups	= gameport_driver_groups,
-	.match		= gameport_bus_match,
-	.probe		= gameport_driver_probe,
-	.remove		= gameport_driver_remove,
-};
-
-static void gameport_set_drv(struct gameport *gameport, struct gameport_driver *drv)
-{
-	mutex_lock(&gameport->drv_mutex);
-	gameport->drv = drv;
-	mutex_unlock(&gameport->drv_mutex);
-}
-
-int gameport_open(struct gameport *gameport, struct gameport_driver *drv, int mode)
-{
-	if (gameport->open) {
-		if (gameport->open(gameport, mode)) {
-			return -1;
-		}
-	} else {
-		if (mode != GAMEPORT_MODE_RAW)
-			return -1;
-	}
-
-	gameport_set_drv(gameport, drv);
-	return 0;
-}
-EXPORT_SYMBOL(gameport_open);
-
-void gameport_close(struct gameport *gameport)
-{
-	timer_delete_sync(&gameport->poll_timer);
-	gameport->poll_handler = NULL;
-	gameport->poll_interval = 0;
-	gameport_set_drv(gameport, NULL);
-	if (gameport->close)
-		gameport->close(gameport);
-}
-EXPORT_SYMBOL(gameport_close);
-
-static int __init gameport_init(void)
-{
-	int error;
-
-	error = bus_register(&gameport_bus);
-	if (error) {
-		pr_err("failed to register gameport bus, error: %d\n", error);
-		return error;
-	}
-
-
-	return 0;
-}
-
-static void __exit gameport_exit(void)
-{
-	bus_unregister(&gameport_bus);
-
-	/*
-	 * There should not be any outstanding events but work may
-	 * still be scheduled so simply cancel it.
-	 */
-	cancel_work_sync(&gameport_event_work);
-}
-
-subsys_initcall(gameport_init);
-module_exit(gameport_exit);
diff --git a/include/linux/gameport.h b/include/linux/gameport.h
deleted file mode 100644
index 9625347c7ac0..000000000000
--- a/include/linux/gameport.h
+++ /dev/null
@@ -1,209 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0-only */
-/*
- *  Copyright (c) 1999-2002 Vojtech Pavlik
- */
-#ifndef _GAMEPORT_H
-#define _GAMEPORT_H
-
-#include <linux/types.h>
-#include <linux/list.h>
-#include <linux/mutex.h>
-#include <linux/device.h>
-#include <linux/timer.h>
-#include <linux/slab.h>
-#include <uapi/linux/gameport.h>
-
-struct gameport {
-
-	void *port_data;	/* Private pointer for gameport drivers */
-	char name[32];
-	char phys[32];
-
-	int io;
-	int speed;
-	int fuzz;
-
-	void (*trigger)(struct gameport *);
-	unsigned char (*read)(struct gameport *);
-	int (*cooked_read)(struct gameport *, int *, int *);
-	int (*calibrate)(struct gameport *, int *, int *);
-	int (*open)(struct gameport *, int);
-	void (*close)(struct gameport *);
-
-	struct timer_list poll_timer;
-	unsigned int poll_interval;	/* in msecs */
-	spinlock_t timer_lock;
-	unsigned int poll_cnt;
-	void (*poll_handler)(struct gameport *);
-
-	struct gameport *parent, *child;
-
-	struct gameport_driver *drv;
-	struct mutex drv_mutex;		/* protects serio->drv so attributes can pin driver */
-
-	struct device dev;
-
-	struct list_head node;
-};
-#define to_gameport_port(d)	container_of(d, struct gameport, dev)
-
-struct gameport_driver {
-	const char *description;
-
-	int (*connect)(struct gameport *, struct gameport_driver *drv);
-	int (*reconnect)(struct gameport *);
-	void (*disconnect)(struct gameport *);
-
-	struct device_driver driver;
-
-	bool ignore;
-};
-#define to_gameport_driver(d)	container_of_const(d, struct gameport_driver, driver)
-
-int gameport_open(struct gameport *gameport, struct gameport_driver *drv, int mode);
-void gameport_close(struct gameport *gameport);
-
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-
-void __gameport_register_port(struct gameport *gameport, struct module *owner);
-/* use a define to avoid include chaining to get THIS_MODULE */
-#define gameport_register_port(gameport) \
-	__gameport_register_port(gameport, THIS_MODULE)
-
-void gameport_unregister_port(struct gameport *gameport);
-
-__printf(2, 3)
-void gameport_set_phys(struct gameport *gameport, const char *fmt, ...);
-
-#else
-
-static inline void gameport_register_port(struct gameport *gameport)
-{
-	return;
-}
-
-static inline void gameport_unregister_port(struct gameport *gameport)
-{
-	return;
-}
-
-static inline __printf(2, 3)
-void gameport_set_phys(struct gameport *gameport, const char *fmt, ...)
-{
-	return;
-}
-
-#endif
-
-static inline struct gameport *gameport_allocate_port(void)
-{
-	struct gameport *gameport = kzalloc_obj(struct gameport);
-
-	return gameport;
-}
-
-static inline void gameport_free_port(struct gameport *gameport)
-{
-	kfree(gameport);
-}
-
-static inline void gameport_set_name(struct gameport *gameport, const char *name)
-{
-	strscpy(gameport->name, name, sizeof(gameport->name));
-}
-
-/*
- * Use the following functions to manipulate gameport's per-port
- * driver-specific data.
- */
-static inline void *gameport_get_drvdata(struct gameport *gameport)
-{
-	return dev_get_drvdata(&gameport->dev);
-}
-
-static inline void gameport_set_drvdata(struct gameport *gameport, void *data)
-{
-	dev_set_drvdata(&gameport->dev, data);
-}
-
-/*
- * Use the following functions to pin gameport's driver in process context
- */
-static inline int gameport_pin_driver(struct gameport *gameport)
-{
-	return mutex_lock_interruptible(&gameport->drv_mutex);
-}
-
-static inline void gameport_unpin_driver(struct gameport *gameport)
-{
-	mutex_unlock(&gameport->drv_mutex);
-}
-
-int __must_check __gameport_register_driver(struct gameport_driver *drv,
-				struct module *owner, const char *mod_name);
-
-/* use a define to avoid include chaining to get THIS_MODULE & friends */
-#define gameport_register_driver(drv) \
-	__gameport_register_driver(drv, THIS_MODULE, KBUILD_MODNAME)
-
-void gameport_unregister_driver(struct gameport_driver *drv);
-
-/**
- * module_gameport_driver() - Helper macro for registering a gameport driver
- * @__gameport_driver: gameport_driver struct
- *
- * Helper macro for gameport drivers which do not do anything special in
- * module init/exit. This eliminates a lot of boilerplate. Each module may
- * only use this macro once, and calling it replaces module_init() and
- * module_exit().
- */
-#define module_gameport_driver(__gameport_driver) \
-	module_driver(__gameport_driver, gameport_register_driver, \
-		       gameport_unregister_driver)
-
-
-static inline void gameport_trigger(struct gameport *gameport)
-{
-	gameport->trigger(gameport);
-}
-
-static inline unsigned char gameport_read(struct gameport *gameport)
-{
-	return gameport->read(gameport);
-}
-
-static inline int gameport_cooked_read(struct gameport *gameport, int *axes, int *buttons)
-{
-	if (gameport->cooked_read)
-		return gameport->cooked_read(gameport, axes, buttons);
-	else
-		return -1;
-}
-
-static inline int gameport_calibrate(struct gameport *gameport, int *axes, int *max)
-{
-	if (gameport->calibrate)
-		return gameport->calibrate(gameport, axes, max);
-	else
-		return -1;
-}
-
-static inline int gameport_time(struct gameport *gameport, int time)
-{
-	return (time * gameport->speed) / 1000;
-}
-
-static inline void gameport_set_poll_handler(struct gameport *gameport, void (*handler)(struct gameport *))
-{
-	gameport->poll_handler = handler;
-}
-
-static inline void gameport_set_poll_interval(struct gameport *gameport, unsigned int msecs)
-{
-	gameport->poll_interval = msecs;
-}
-
-void gameport_start_polling(struct gameport *gameport);
-void gameport_stop_polling(struct gameport *gameport);
-
-#endif
diff --git a/scripts/coccinelle/tests/unsigned_lesser_than_zero.cocci b/scripts/coccinelle/tests/unsigned_lesser_than_zero.cocci
index 5e188c62d8a9..6d156225eff7 100644
--- a/scripts/coccinelle/tests/unsigned_lesser_than_zero.cocci
+++ b/scripts/coccinelle/tests/unsigned_lesser_than_zero.cocci
@@ -37,7 +37,7 @@ position r_cmp.p;
 typedef s8, s16, s32, s64;
 {char, short, int, long, long long, ssize_t, s8, s16, s32, s64} vs;
 expression c, e, v;
-identifier f !~ "^(ata_id_queue_depth|btrfs_copy_from_user|dma_map_sg|dma_map_sg_attrs|fls|fls64|gameport_time|get_write_extents|nla_len|ntoh24|of_flat_dt_match|of_get_child_count|uart_circ_chars_pending|[A-Z0-9_]+)$";
+identifier f !~ "^(ata_id_queue_depth|btrfs_copy_from_user|dma_map_sg|dma_map_sg_attrs|fls|fls64|get_write_extents|nla_len|ntoh24|of_flat_dt_match|of_get_child_count|uart_circ_chars_pending|[A-Z0-9_]+)$";
 @@
 
 (
-- 
2.43.0


