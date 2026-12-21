Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37BF7606A339
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 23:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=c1/isYn4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtZ5F6y7Pz2yl0;
	Tue, 22 Dec 2026 10:21:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::636"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797895281;
	cv=none; b=htEMpLDR+/RrcAzWkKo3uMZLDjaxuXnQX/pCRqtINuaVrsYY1K2qBb7OH9+HcHBviVuB/ESi9QfTD6ZbLcpRAtdoaOkTTdt9IVXsPQEYW+I/uCh3pungzXnTMX6kG6Ddiwml8Qw6A8p5ukYGNpkOd1gXyJXpSJ33dn5VA93uCpWYc+0MozBD0aT0VbjdJUH6ic9ctHDUF0vykcnE0w22JsuWPHSXe4BBzZYu3Ld6bGTXoxF6a3Zc/P7QjchE0MP7ThDdR8lf7ETbeJZeMWieXRz31Z5Yb9Z3Olyf2UEOnzw2fLQaHJ2IfjIBLcY7fSyOKIIk79ledMGSbXAr3Qbk9g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797895281; c=relaxed/relaxed;
	bh=25DqYxSoZCJk3k26cr452smPNhYNEGU0nvL/fTKi6Lw=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=Aol4rSA7hCl7pXrhD4QOpGrrVIBpQcGi4g/7rt5t6fDvyo6qEXkq6/2PSM/fo0MWwxW2urNkTPMih+xtdgKE7MFw2alMCwSmZbwsvsm9GlSt4TSwwiyouA8xLO/upGAJeVS0lrAiijahwctcujnj3lfgLcLqV4h7YIR36tYe05RByiK83wFWvjvAf6F0ypBZ3+1BVxvycebUs87dyqUAcZ8W7ZfCQMIGaC58ME+Qnkid5umGMluFR3QrxoAnyKE3+N59vRzq4ZnfwK0ujJn6bnYVrMvGef8xJBP3SdyzC8QdUtfZwxUvpMzfmW54ZFVNkHPxanLHpR7LUdBWWCs8qA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au; dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=c1/isYn4; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::636; helo=mail-pl1-x636.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org) smtp.mailfrom=tle.id.au
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=c1/isYn4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=tle.id.au (client-ip=2607:f8b0:4864:20::636; helo=mail-pl1-x636.google.com; envelope-from=8@tle.id.au; receiver=lists.ozlabs.org)
Received: from mail-pl1-x636.google.com (mail-pl1-x636.google.com [IPv6:2607:f8b0:4864:20::636])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtZ5D30HRz2yfN
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 10:21:19 +1100 (AEDT)
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f596345d15so1467185ad.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 15:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797895277; x=1798500077; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=25DqYxSoZCJk3k26cr452smPNhYNEGU0nvL/fTKi6Lw=;
        b=c1/isYn4Arw+KYryx02l2n7n4j9JW/xEUimC/S3uBx7XYUBeW+ei8XqEeljwQiytYg
         W/57yC2wLHMeQlQA7z+HyusQzXRP5gVaTteLAAT74Zw2HIMGGNKp7fOVikrGsAYzWZ/x
         XRaFl1V9aBEH1OCv2i/lVZ46K7PB6kyJsKCO2TnGeEtEbdCJkDi9jkzctZq/43sB5RkV
         U8kR56MQMiozgRBapwbSSAOayaQkPE4cvzq3Ni90NFlWE6RAX3FBcXRh/saN9y9hMuDg
         XD+r/rZBq5M3Q1YSH+uh9nlr+GLZfgDVXAKTrCpjNJ9n3DNvpHEM0xZNNBrfiXXrzw9B
         0e5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895277; x=1798500077;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=25DqYxSoZCJk3k26cr452smPNhYNEGU0nvL/fTKi6Lw=;
        b=R7YvNJS2XBjSTJrTDZscgKpCgOu0jikVB1wLAwnHbrTShNrK5jKGXosNXD1CeJeqFs
         hmTe7Ze+KcaN3VGs22ek9kBd9A04T/kPDjpydEL3mB+CqGnxC4xNWm6LaOpzMxXwAgsV
         dKvh5MIFG1M+0NNG7iSwvZi7rihhdkmRQrHCN1SvuXD1kjJVP4L2OeXEjpGP7FC5mINQ
         NNunnSNOd2wFDZp0rvwpPsPO5nxzpOwjiYfUwFNazZvg36NOiCYYxvP5XXeI3aCfhqWQ
         ouFQfJGU4c3ekdmJaSQX88ZuzEFIS0lYb5HZsCjTPhWJ3oLQfC6aErRQxAZN3ONoucoB
         OSNw==
X-Gm-Message-State: AB4q+uFHNgIwWyjKh4w4u8JdruNWcZ/MQEjANuKWCPUkA8G5za2xnmyf
	aFmswIngFGdinXik6mW8kEXcTu9V3l+SEtWiBat885iQkj84ZJ+D7cBajfqhkUGvAUM=
X-Gm-Gg: AZFdTZdbCHAOJjZGJMweTaAcdgvS9f7N6eDCpoGgJTnIhMUAXsHU0bp9WKStayKsEwS
	vVF3sO1WFVyHumhsGlOTmkI1k2AKDyM0OWoB/I+wvibfn1lAAnOWbBOXkzg2oKPVIlet6B5IKf8
	Xj1ZrQj0rXG1nQbst19EqwXLGNEJNmCxXeFBa0MqLOg7StBj79lXjh5zqE6S8RzUPvVSVxc9Am3
	SkjUv1t27NuZ7fiHHoBrBnnYWLa+UTkGLa+NegBNWhVvdCaODZOrAD8p8qKlt4qXPWGTMLK3RDv
	vT/Pdv/rQe3Ybz8rkEiO+XsKEetctnPnBqgyg1JVLPmgAOoEFRFhQlJt+bNGLAqfnR2D8m3hwvO
	z7aKa6luSI3eoolTb/b+yEvcDP0VIMWFVHVmQqOm3TH1aMZQWq4By3m6m0HzIlDxzn7TEyc9K8B
	4Zuq2Ka5M/GSoScDJlBixA3FhRSRKc/X6Q7GQYT7qiZ3Ln/w3lHoDyZPnePf89TK1HXljXtbWR7
	ZG4ciZsMvAgEfRwTvNHcEWi/l5GTB4+vSqB+4a+9tXaEAZY7b2XN17PmrQdS3Z4dYXCaqP9XHWK
	5+uD/FNdsIGGkapXx2xxr04HgGf5bsCAueBemGTs6Fyd9tHBVSviKUVh3AQWNpBOLGs2jUFY9iX
	BXJ0rP+RoN57EbBxwSTuT2drM56h1H4flMe0BTy4II/aNuue/eFxw6Wctzr7m6eC4yt+5lPJrDO
	PafunjF2g2twcUSmU=
X-Received: by 2002:a17:902:ce01:b0:2f7:6094:2dba with SMTP id d9443c01a7336-2f772373407mr907345ad.57.1797895277223;
        Mon, 21 Dec 2026 15:21:17 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-e096-8d40-4dd5-751d.sta.dodo.net.au. [2403:4800:34cf:9200:e096:8d40:4dd5:751d])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7f6sm54448395ad.32.2026.12.21.15.21.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 15:21:16 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Segher Boessenkool <segher@kernel.crashing.org>,
	Julian Vetter <julian@outer-limits.org>,
	Madalin Bucur <madalin.bucur@nxp.com>,
	Sean Anderson <sean.anderson@linux.dev>,
	Andrew Donnellan <andrew+kernel@donnellan.id.au>,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 0/2] powerpc/io: Speed up the I/O block operations
Date: Tue, 22 Dec 2026 10:21:03 +1100
Message-ID: <20261221232105.3275-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

_memcpy_fromio() reads the device four bytes at a time and executes an
eieio after every read. On a POWER9 with a Radeon RX 6600 that makes one
memcpy_fromio() of 32 MiB, which amdgpu does while probing the card,
take 12 seconds of the boot. The same copy takes 58 seconds once the
desktop is running.

Patch 1 makes the three block operations use machine word accesses.
This alone halves the time during probe (12.22 s -> 6.11 s).

Patch 2 removes the eieio after each read in _memcpy_fromio(). It makes
no difference during probe, but once the system is up it takes the copy
from 58 s to 10 s on its own, and to 5 s together with patch 1. I have
not found out why the barrier is so much more expensive at that point;
the numbers and what I ruled out are in the commit message.

Removing the eieio was proposed by Julian Vetter last year [1] and not
merged; the discussion asked what the benefit is. The patches are
independent, so patch 1 can be taken alone if patch 2 is still not
wanted. _insb() and friends are not touched.

With patch 1, callers that use these functions on registers get 8-byte
accesses on 64-bit: fsl_lbc, fman and the ocxl global MMIO sysfs file.
I have no hardware to test those, hence the Cc.

Tested on a Raptor Blackbird (POWER9, PowerNV, little endian) only.

[1] https://lore.kernel.org/linuxppc-dev/20250128135711.1625747-1-julian@outer-limits.org/

Trung Lê (2):
  powerpc/io: Use machine word accesses in the I/O block operations
  powerpc/io: Do not order every read in _memcpy_fromio()

 arch/powerpc/kernel/io.c | 53 +++++++++++++++++++++++-----------------
 1 file changed, 30 insertions(+), 23 deletions(-)

-- 
2.56.1


