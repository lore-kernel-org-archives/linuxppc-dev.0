Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B6A606A31F
	for <linuxppc-dev@archiver.kernel.org>; Sun,  6 Dec 2026 21:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dxyKZX1v
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjJ1w4nJWz2xKQ;
	Mon, 07 Dec 2026 08:16:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:36::7"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796591780;
	cv=none; b=Q5TvRPkn8JfJytsvO14VWxwDrzln/Sl7scj1vy5sBWJqr7CUfPRD6HyfLCmG/pafBpCxV8S2zA/vcSvuOVUVJ1+9O/vuSP1kI5lAFf4GndzCG7DlQIKuGCK1y52gR3xUv5WzCY2LLWMzgOlYp7h2lStpC+o7AbjwYRJl+cCYe1hqkp0K3BEYB4HiSr9xNs+qbcQuO5WjzyV3j53Tu+++FQlFNxi9ttmDtwOapO1dWgT955py867ixWCGuthGd7aJ5DKvsdny4nuL05qzrUgqUz6BeLpQcW9NZgbMy6oxXCuEFyBzyvoGl+5g9T2GcgfoSdUkpqfgbZW6Xh5g9f80HQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796591780; c=relaxed/relaxed;
	bh=Cef90DOrtQLskmsayQxE4etZEr1YJLkb4XPe1vka0Pw=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=dxvGXdBXQaWQvIeVDFcNn7AsHMh5xeXd7bgFy3+yVn0uK86O3PwAtRyXJnec2J06MckKjqaN9lvQ+ybRusrJlDeho8bVBiWNhSyIFBMbN9ZOjySkXZ/l2L8y6o9aPsABXgJev9QA+TtYTeOE19l1xtVjKFXgpw3rZuSlnDTS8Clc7b2TNTR08LFbIqvNQMQpQS79obJVs3/7ubmAcFk3HEM+ut55kH2thVfQBojxiS8HI2vcUAHFdaY9UyMwpORpcJaQhyRheQ2NUV+B+c599u4SPaQanKWoVU9S6Wnh4/G563fHv7oVdJ20zuhdtxg2WC6AkisCBW+16CAoevBwWA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dxyKZX1v; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:36::7; helo=mail-dy2-x07.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dxyKZX1v;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:36::7; helo=mail-dy2-x07.google.com; envelope-from=enelsonmoore@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy2-x07.google.com (mail-dy2-x07.google.com [IPv6:2607:f8b0:4864:36::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjJ1v1G0Rz2xGF
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 08:16:18 +1100 (AEDT)
Received: by mail-dy2-x07.google.com with SMTP id 5a478bee46e88-382afece6d8so947851eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 06 Dec 2026 13:16:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796591775; x=1797196575; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cef90DOrtQLskmsayQxE4etZEr1YJLkb4XPe1vka0Pw=;
        b=dxyKZX1vwrs3DnW4wXRMGzI9+W5t0FxMZl25ufnDTPglw3A2MIBBMq4hljcdx+cHzR
         AAhqYpx5y2RTtGizA3EjUT/vy0id1YkufZgOR8WWNv5IHcDoEMtFsD/usDpc6AVCgEXq
         Z3MO7MeCuR4jW0y+1WPNqM9XphhuXbT4jD0Lbe7j786ih6FC+2NSSx3wQzxuknU5TAcx
         9BU0NECER6HzsM0y0LkAOR4ouO2hpb4KDdM7MIzYjEe5PhyI68hmFMz/9ZBqqrGKd/AA
         21qQHD+q6WMe96EKY5PlZeDFMuJxS6hKnrau6Ntec5DIcHl8FFxiWjtIbj6pSyJGZpqy
         drGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796591775; x=1797196575;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Cef90DOrtQLskmsayQxE4etZEr1YJLkb4XPe1vka0Pw=;
        b=NiPLuKdv8O4GVn3P8A/hKGJjj53w6n0ypD+fs/PbrWsX7GTqiD/aEhEW6mIP1uB+us
         7ry4oIF+Nvakh7nLqDhlW7e0XfYRo3Y4Jh6b+mEtRsv0FB6VB2FBTCqDTxULmu5Ab78S
         qhnv97gAGjFxgXjYBSxDceJHGK6jUwyOBD1pCSV7fCK+dAy7FMTMmmE2ZHk18K3vZJ+A
         z1K711ADcUxSZwWaal60xqH1guzrICsCVuQX8mbcMpepWOeS7hbb1p/8JN7fbNWfnuDL
         ain+8RU/gLIRklNn0aNPmrQ2xK5aMvfFyqs4JCIJgrdUhEG4ls1OTlLDeNy1j4pAjVA0
         4Jdw==
X-Forwarded-Encrypted: i=1; AL+hErFzv0J9FFwXCaJpuo3TdMmRDvJSeZZ8aGOPGvw5Dn3J+ILHZau8wvcMUjw4K0/7F+5w7gFLg6g2evSyL/g=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEV8/QcfluwVzC8thqSzFzG/exQkrhZVVxmAxH+kFPO6v5HS+fr
	NzL26nY4utGTFRxQmImnf+y7NNX21kQmj7fo3DGWRf+ognlOiDq4m5iu
X-Gm-Gg: AZFdTZfkxpWyXaqI9vXTWwgIdzhqa1IeoobAfwhMBQkt9V3pcnvqCMT7CFac7MWcP3x
	AHFT4OhnLmOTOezrtyi3krXvCxj/DlMuliwK9plVIQ1ASZJEF+O/IrbtKqKQB4S8qc/5d4c5owT
	xIxtyNHU3VrYppcMPCxs4DTb6byockY0yc2Lvplx/KWz3lHlTqbtbQqXm4d+nXEHQzTp6lE/8D4
	6QWTYhgDKN+qS6+ML4h/zkQtmcvaUE2jaDS5QkJYfVPJeddg3TUfJnjWsu3m3DEW7KRBG7roMuN
	pL2pyfXrIiTM3/AYcmKtCF7E7Aq9wjsd1nHuYuOPiatSJDl89avJ8nM56rEHbH+aV66INNJObXT
	3VPD2TMhJlcAuorL8kyoRIYr9CxV1dxfN/4jAisCosba+aR0ppzb5IxVx5gjK0Vz3tCvUTrRIum
	dGjfpnZ7aAKGTVgA2YL2FBR1IqTw6P97nAkV7rpuolyBgqqAJN5obnhMRUpZqhNrL0CKb3xSXex
	+t5gHp2XqKWFhEBME2acaMxVadSP7KgXn85x7OTEiiVXgmRTUQy9/BlyQhB5sHo/o0xHCVnK3IT
	XTgO4fkx1Ws2nQdduw4ediLMygbsmbYOJaAYaa18R/MS1A6qYVmzZhxYOyEmGde2t8RFejSKSSO
	+4ELcNSpKRtcuK8/yATw8KQ/sfB2PGylGngDVqVGY28T9YroyjKk0fQLUggrud19lwSUeyw9Qoi
	wpi8CUVYKGO9yM9qpVpT4=
X-Received: by 2002:a05:7300:4351:b0:383:71a:2b14 with SMTP id 5a478bee46e88-3875216184emr11178202eec.10.1796591774535;
        Sun, 06 Dec 2026 13:16:14 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm32648109eec.6.2026.12.06.13.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:16:14 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	devicetree@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH] powerpc: dts: replace GPLv2 license headers with SPDX-License-Identifier
Date: Sun,  6 Dec 2026 13:15:55 -0800
Message-ID: <20261206211605.145412-1-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Many files in arch/powerpc/boot/dts contain GPLv2 boilerplate text in
their header comments. Replace this text with SPDX-License-Identifier
comments. Also take the opportunity to fix a few typos and formatting
issues noticed while reviewing these changes.

These changes were largely scripted.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 arch/powerpc/boot/dts/akebono.dts     |  5 +----
 arch/powerpc/boot/dts/bamboo.dts      |  5 +----
 arch/powerpc/boot/dts/canyonlands.dts |  5 +----
 arch/powerpc/boot/dts/currituck.dts   |  5 +----
 arch/powerpc/boot/dts/ebony.dts       |  5 +----
 arch/powerpc/boot/dts/eiger.dts       |  5 +----
 arch/powerpc/boot/dts/fsp2.dts        |  5 +----
 arch/powerpc/boot/dts/glacier.dts     |  5 +----
 arch/powerpc/boot/dts/holly.dts       |  5 +----
 arch/powerpc/boot/dts/icon.dts        |  5 +----
 arch/powerpc/boot/dts/iss4xx-mpic.dts |  5 +----
 arch/powerpc/boot/dts/iss4xx.dts      |  5 +----
 arch/powerpc/boot/dts/katmai.dts      |  5 +----
 arch/powerpc/boot/dts/ksi8560.dts     |  7 ++-----
 arch/powerpc/boot/dts/kuroboxHD.dts   | 11 +++--------
 arch/powerpc/boot/dts/kuroboxHG.dts   | 11 +++--------
 arch/powerpc/boot/dts/mvme5100.dts    |  5 +----
 arch/powerpc/boot/dts/rainier.dts     |  6 +-----
 arch/powerpc/boot/dts/redwood.dts     |  5 +----
 arch/powerpc/boot/dts/sam440ep.dts    |  5 +----
 arch/powerpc/boot/dts/sequoia.dts     |  6 +-----
 arch/powerpc/boot/dts/storcenter.dts  |  5 +----
 arch/powerpc/boot/dts/taishan.dts     |  5 +----
 arch/powerpc/boot/dts/warp.dts        |  5 +----
 arch/powerpc/boot/dts/yosemite.dts    |  5 +----
 25 files changed, 30 insertions(+), 111 deletions(-)

diff --git a/arch/powerpc/boot/dts/akebono.dts b/arch/powerpc/boot/dts/akebono.dts
index 343326c30380..38ac55764695 100644
--- a/arch/powerpc/boot/dts/akebono.dts
+++ b/arch/powerpc/boot/dts/akebono.dts
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for IBM Embedded PPC 476 Platform
  *
  * Copyright © 2013 Tony Breeds IBM Corporation
  * Copyright © 2013 Alistair Popple IBM Corporation
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/bamboo.dts b/arch/powerpc/boot/dts/bamboo.dts
index b5861fa3836c..07e862cec5c2 100644
--- a/arch/powerpc/boot/dts/bamboo.dts
+++ b/arch/powerpc/boot/dts/bamboo.dts
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for AMCC Bamboo
  *
@@ -5,10 +6,6 @@
  * Josh Boyer <jwboyer@linux.vnet.ibm.com>
  *
  * FIXME: Draft only!
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/canyonlands.dts b/arch/powerpc/boot/dts/canyonlands.dts
index 5db1bff6b23d..35c2df6fb62a 100644
--- a/arch/powerpc/boot/dts/canyonlands.dts
+++ b/arch/powerpc/boot/dts/canyonlands.dts
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for AMCC Canyonlands (460EX)
  *
  * Copyright 2008-2009 DENX Software Engineering, Stefan Roese <sr@denx.de>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/currituck.dts b/arch/powerpc/boot/dts/currituck.dts
index aea8af810106..956a89153798 100644
--- a/arch/powerpc/boot/dts/currituck.dts
+++ b/arch/powerpc/boot/dts/currituck.dts
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for IBM Embedded PPC 476 Platform
  *
  * Copyright © 2011 Tony Breeds IBM Corporation
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/ebony.dts b/arch/powerpc/boot/dts/ebony.dts
index 5d11e6ea7405..c7cf1ff7cbf9 100644
--- a/arch/powerpc/boot/dts/ebony.dts
+++ b/arch/powerpc/boot/dts/ebony.dts
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for IBM Ebony
  *
@@ -5,10 +6,6 @@
  * Josh Boyer <jwboyer@linux.vnet.ibm.com>, David Gibson <dwg@au1.ibm.com>
  *
  * FIXME: Draft only!
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/eiger.dts b/arch/powerpc/boot/dts/eiger.dts
index 7a1231d9d6f0..bba12f7a95d1 100644
--- a/arch/powerpc/boot/dts/eiger.dts
+++ b/arch/powerpc/boot/dts/eiger.dts
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for AMCC (AppliedMicro) Eiger(460SX)
  *
  * Copyright 2009 AMCC (AppliedMicro) <ttnguyen@amcc.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/fsp2.dts b/arch/powerpc/boot/dts/fsp2.dts
index 9311b86b1bd9..44fb76b68577 100644
--- a/arch/powerpc/boot/dts/fsp2.dts
+++ b/arch/powerpc/boot/dts/fsp2.dts
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for FSP2
  *
  * Copyright 2010,2012 IBM Corp.
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 
diff --git a/arch/powerpc/boot/dts/glacier.dts b/arch/powerpc/boot/dts/glacier.dts
index e84ff1afb58c..9c80e3bfea31 100644
--- a/arch/powerpc/boot/dts/glacier.dts
+++ b/arch/powerpc/boot/dts/glacier.dts
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for AMCC Glacier (460GT)
  *
  * Copyright 2008-2010 DENX Software Engineering, Stefan Roese <sr@denx.de>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/holly.dts b/arch/powerpc/boot/dts/holly.dts
index 02bd304c7d38..173bbd7bf22e 100644
--- a/arch/powerpc/boot/dts/holly.dts
+++ b/arch/powerpc/boot/dts/holly.dts
@@ -1,13 +1,10 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for IBM Holly (PPC 750CL with TSI controller)
  * Copyright 2007, IBM Corporation
  *
  * Stephen Winiecki <stevewin@us.ibm.com>
  * Josh Boyer <jwboyer@linux.vnet.ibm.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/icon.dts b/arch/powerpc/boot/dts/icon.dts
index 4fd7a4fbb4fb..9fc54eaa07f6 100644
--- a/arch/powerpc/boot/dts/icon.dts
+++ b/arch/powerpc/boot/dts/icon.dts
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for Mosaix Technologies, Inc. ICON board
  *
  * Copyright 2010 DENX Software Engineering, Stefan Roese <sr@denx.de>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/iss4xx-mpic.dts b/arch/powerpc/boot/dts/iss4xx-mpic.dts
index c9f90f1a9c8e..e90f1cb6d023 100644
--- a/arch/powerpc/boot/dts/iss4xx-mpic.dts
+++ b/arch/powerpc/boot/dts/iss4xx-mpic.dts
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for IBM Embedded PPC 476 Platform
  *
@@ -6,10 +7,6 @@
  * Based on earlier code:
  *     Copyright (c) 2006, 2007 IBM Corp.
  *     Josh Boyer <jwboyer@linux.vnet.ibm.com>, David Gibson <dwg@au1.ibm.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/iss4xx.dts b/arch/powerpc/boot/dts/iss4xx.dts
index 5533aff25e41..8ffa83fd1185 100644
--- a/arch/powerpc/boot/dts/iss4xx.dts
+++ b/arch/powerpc/boot/dts/iss4xx.dts
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for IBM Embedded PPC 476 Platform
  *
@@ -6,10 +7,6 @@
  * Based on earlier code:
  *    Copyright (c) 2006, 2007 IBM Corp.
  *    Josh Boyer <jwboyer@linux.vnet.ibm.com>, David Gibson <dwg@au1.ibm.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/katmai.dts b/arch/powerpc/boot/dts/katmai.dts
index 4262b2bbd6de..e001936e56b6 100644
--- a/arch/powerpc/boot/dts/katmai.dts
+++ b/arch/powerpc/boot/dts/katmai.dts
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for AMCC Katmai eval board
  *
@@ -6,10 +7,6 @@
  *
  * Copyright (c) 2006, 2007 IBM Corp.
  * Josh Boyer <jwboyer@linux.vnet.ibm.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/ksi8560.dts b/arch/powerpc/boot/dts/ksi8560.dts
index 37a7eb576d02..64fc8c88aaed 100644
--- a/arch/powerpc/boot/dts/ksi8560.dts
+++ b/arch/powerpc/boot/dts/ksi8560.dts
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for Emerson KSI8560
  *
@@ -5,11 +6,7 @@
  *
  * Based on mpc8560ads.dts
  *
- * 2008 (c) MontaVista, Software, Inc.  This file is licensed under
- * the terms of the GNU General Public License version 2.  This program
- * is licensed "as is" without any warranty of any kind, whether express
- * or implied.
- *
+ * 2008 (c) MontaVista, Software, Inc.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/kuroboxHD.dts b/arch/powerpc/boot/dts/kuroboxHD.dts
index 0a4545159e80..3a4115cddd1f 100644
--- a/arch/powerpc/boot/dts/kuroboxHD.dts
+++ b/arch/powerpc/boot/dts/kuroboxHD.dts
@@ -1,5 +1,6 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
- * Device Tree Souce for Buffalo KuroboxHD
+ * Device Tree Source for Buffalo KuroboxHD
  *
  * Choose CONFIG_LINKSTATION to build a kernel for KuroboxHD, or use
  * the default configuration linkstation_defconfig.
@@ -9,13 +10,7 @@
  * 2006 (c) G. Liakhovetski <g.liakhovetski@gmx.de>
  * Copyright 2008 Freescale Semiconductor, Inc.
  *
- * This file is licensed under
- * the terms of the GNU General Public License version 2.  This program
- * is licensed "as is" without any warranty of any kind, whether express
- * or implied.
-
-XXXX add flash parts, rtc, ??
-
+ * XXXX add flash parts, rtc, ??
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/kuroboxHG.dts b/arch/powerpc/boot/dts/kuroboxHG.dts
index 0e758b347cdb..068cb6288d07 100644
--- a/arch/powerpc/boot/dts/kuroboxHG.dts
+++ b/arch/powerpc/boot/dts/kuroboxHG.dts
@@ -1,5 +1,6 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
- * Device Tree Souce for Buffalo KuroboxHG
+ * Device Tree Source for Buffalo KuroboxHG
  *
  * Choose CONFIG_LINKSTATION to build a kernel for KuroboxHG, or use
  * the default configuration linkstation_defconfig.
@@ -9,13 +10,7 @@
  * 2006 (c) G. Liakhovetski <g.liakhovetski@gmx.de>
  * Copyright 2008 Freescale Semiconductor, Inc.
  *
- * This file is licensed under
- * the terms of the GNU General Public License version 2.  This program
- * is licensed "as is" without any warranty of any kind, whether express
- * or implied.
-
-XXXX add flash parts, rtc, ??
-
+ * XXXX add flash parts, rtc, ??
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/mvme5100.dts b/arch/powerpc/boot/dts/mvme5100.dts
index a7eb6d25903d..4842a9830f7f 100644
--- a/arch/powerpc/boot/dts/mvme5100.dts
+++ b/arch/powerpc/boot/dts/mvme5100.dts
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for Motorola/Emerson MVME5100.
  *
  * Copyright 2013 CSC Australia Pty. Ltd.
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/rainier.dts b/arch/powerpc/boot/dts/rainier.dts
index e59829cff556..bc1df62b81f2 100644
--- a/arch/powerpc/boot/dts/rainier.dts
+++ b/arch/powerpc/boot/dts/rainier.dts
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for AMCC Rainier
  *
@@ -5,11 +6,6 @@
  * Copyright (c) 2007 MontaVista Software, Inc.
  *
  * FIXME: Draft only!
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
- *
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/redwood.dts b/arch/powerpc/boot/dts/redwood.dts
index 3c849e23e5f3..0c7264e377ab 100644
--- a/arch/powerpc/boot/dts/redwood.dts
+++ b/arch/powerpc/boot/dts/redwood.dts
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for AMCC Redwood(460SX)
  *
  * Copyright 2008 AMCC <tmarri@amcc.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/sam440ep.dts b/arch/powerpc/boot/dts/sam440ep.dts
index 7d15f18e1180..69f5cfdadd4a 100644
--- a/arch/powerpc/boot/dts/sam440ep.dts
+++ b/arch/powerpc/boot/dts/sam440ep.dts
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for ACube Sam440ep  based off bamboo.dts code 
  * original copyrights below 
@@ -7,10 +8,6 @@
  *
  * Modified from bamboo.dts for sam440ep:
  * Copyright 2008 Giuseppe Coviello <gicoviello@gmail.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/sequoia.dts b/arch/powerpc/boot/dts/sequoia.dts
index 60d211da9593..230bfedb62ed 100644
--- a/arch/powerpc/boot/dts/sequoia.dts
+++ b/arch/powerpc/boot/dts/sequoia.dts
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for AMCC Sequoia
  *
@@ -5,11 +6,6 @@
  * Copyright (c) 2006, 2007 IBM Corp.
  *
  * FIXME: Draft only!
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
- *
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/storcenter.dts b/arch/powerpc/boot/dts/storcenter.dts
index 99f6f544dc5f..0e279b74b9ce 100644
--- a/arch/powerpc/boot/dts/storcenter.dts
+++ b/arch/powerpc/boot/dts/storcenter.dts
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for IOMEGA StorCenter
  *
@@ -5,10 +6,6 @@
  * Copyright 2007 Jon Loeliger
  *
  * Based on the Kurobox DTS by G. Liakhovetski <g.liakhovetski@gmx.de>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/taishan.dts b/arch/powerpc/boot/dts/taishan.dts
index 803f1bff7fa8..69c00e6ff254 100644
--- a/arch/powerpc/boot/dts/taishan.dts
+++ b/arch/powerpc/boot/dts/taishan.dts
@@ -1,13 +1,10 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for IBM/AMCC Taishan
  *
  * Copyright 2007 IBM Corp.
  * Hugh Blemings <hugh@au.ibm.com> based off code by
  * Josh Boyer <jwboyer@linux.vnet.ibm.com>, David Gibson <dwg@au1.ibm.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/warp.dts b/arch/powerpc/boot/dts/warp.dts
index aa62d08e97c2..72f383921b86 100644
--- a/arch/powerpc/boot/dts/warp.dts
+++ b/arch/powerpc/boot/dts/warp.dts
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for PIKA Warp
  *
  * Copyright (c) 2008-2009 PIKA Technologies
  *   Sean MacLennan <smaclennan@pikatech.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
diff --git a/arch/powerpc/boot/dts/yosemite.dts b/arch/powerpc/boot/dts/yosemite.dts
index 56508785ce13..ecd7b0dc085c 100644
--- a/arch/powerpc/boot/dts/yosemite.dts
+++ b/arch/powerpc/boot/dts/yosemite.dts
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Device Tree Source for AMCC Yosemite
  *
  * Copyright 2008 IBM Corp.
  * Josh Boyer <jwboyer@linux.vnet.ibm.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2.  This program is licensed "as is" without
- * any warranty of any kind, whether express or implied.
  */
 
 /dts-v1/;
-- 
2.43.0


