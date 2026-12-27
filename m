Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D69606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sun, 27 Dec 2026 15:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMfddjZP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jy39q2SXPz304Q;
	Mon, 28 Dec 2026 02:22:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798384943;
	cv=none; b=UZePyZAbvJZt+RmPxjKPcqZMVHSwMs3kyihs+j5K2xa0BfZG8RhkP3txAbAtUoaND2Q2jtzPZm6EVNwz59iTEe3IEBimzrNiZy1NLGr1YGEbZOrW9TEr2jbcYWLzJXD+LfcvlLLgDVNfnGs19FbzMuIRc/x+W64xrEOhMOruSX0sumYJs16kyOSvv7p9Uo8JOtoz0bXJS12ce6nV/fCOtvRxwQ3ABYJXs2+oIEHjhhqL70q6MmqAYau4kN9vQmXqpIumceOxYKXiF5ZdulDND88rBbRkzRFDbnyjvK7UHr+MUrorlmuPbdBrR8j/Veh99dk7U7kVdIdQtwm90l5Ajg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798384943; c=relaxed/relaxed;
	bh=/fTnpjJw8ThAFh3DKn0mmGYwS8FMZbeAXPxqzYeCx1o=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=n929/SUta+K0+q/bcukfVlVdV0utpRSUaV6eIVCHGlbdfp6zeZ53vHir/Z1jD2RilwOWXEIMSVGTSibnLDfenjVb7jUwaLeeFnNi3GuEX848YrrgNDQmq54uzNwBAEiHSPm1E71pWM5PcSmcIxs6lltlYOWNeoSD6UVAZtXlfM7aShFfq96trFBk2oq2/athn0nwtoxC0PxDRs5N4rYKvRpLTdvRnKvAL653HVE46+pWacAJ99bzOOqJ1JDZp0CIwILFZsvEvbbmdwLNTvFbgG7JBB7+4gMIECnHvB6jcfnBe4iGHhfq93189Gzay0meSykRi6WcAIhnbj0aE8F+rA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMfddjZP; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMfddjZP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com; envelope-from=pepe.schlehofer@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com [IPv6:2a00:1450:4864:20::32a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jy39p0T7Vz2xpt
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 02:22:21 +1100 (AEDT)
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso36112085e9.1
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 27 Dec 2026 07:22:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798384933; x=1798989733; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/fTnpjJw8ThAFh3DKn0mmGYwS8FMZbeAXPxqzYeCx1o=;
        b=PMfddjZPhAiytWKpjRqNWIm8kXsDJrP9Ok7VBs42+qa9NJdOEKGkpe7sIHMsBEE6BL
         j9b25lAI7YfbfIG5rlJYeXLP4yKLOGUzh1B0+ZXDqlSIJdtxag2TC4WxTQnPQOS5Qfxu
         4pJKXVbZnIVB+vhm6S+ISMtAJFhdnPXeU5Pucixw8QwajrRZXPhYwqES54b+zoyFKeXy
         7I85FTOKdu0z4vRE3NnYh04p+YnAdHC+zAq11xG4++Wc5ZkTHANgswGDFC6kYmxuejBj
         hJPpe4+nGHix0DRwCLxVm6v2lqMcYSFDmEu+rOb15an2PMaFchzxp1HOT/MGZRh2xtlR
         3QIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798384933; x=1798989733;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/fTnpjJw8ThAFh3DKn0mmGYwS8FMZbeAXPxqzYeCx1o=;
        b=OakTSwAM5H0YA2kWKcYJW0JA5KWbleW7LzMrU2sv2oy7xOJcNTAq0bI9uRsPH8cm/f
         SNbzE65edtQko5Wc+FtsTU/I2Tk92mLrOVB/pfk+c9DdKH3w4MDLR0S0k6/MPUQ+TGxF
         V1kWATgn/UL5nTkTDF0LWJUUW/cnrNHD9wNcYTZdu29CpWLVbeksuv5CIdGPsTIeIU2T
         dpMuSlsopDG/2DzSsby/dCEZXoJ9kEQ79JPN5hvPvJnBPJRrWjBmMgTdX8ccp4X75HBL
         rImvQ1T+zuXrsLH7Gf5sDHdEapoWzjTuqqG3+lZqQ+DuEptwXuT3oEDWe86TrTDKpwip
         Ng2w==
X-Forwarded-Encrypted: i=1; AL+hErFHHmxjnTMzsY0d/dWJXm+/dPHWKp78uyMehv+Sy+Teoq3clPTKkP8E45OkMBJXcjjed4VIr8+DjTJ9xc8=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uF1i2bhuAt4xjWaQQ+abo1q9nQwMPrZdjFDdIobCA//6/eXDv60
	Quws4+fGqkfOqGnT8xCrBqanFVEnsd3wokd846IjbnaFUihtb88nuC7B
X-Gm-Gg: AZFdTZe+KDE3DPqDx1Yd4j3Yqtp8m84wavyNm2KtFSS8mX2VK0ItEab+hOrSxcX9zPu
	VBi1ZgF8mfKxaGaEFJFYuWkP+WOTIydUAfCsiFTMDHc4S6BZ5rfCUTlSivUFicWtn5iPtrLzuws
	+9UWlZ9KB9V2WituumTmMFPDemhRCjz+vBAJvsujCbn1TL5iualGiHaXjmMkmLCInYPF2Vx0VwQ
	U6hdOukZmciacTpU7k4SqHk3qxGr/p8CESQ7J9AOkHn0zYxqUUUHT6+81zQE0JJim6yXm4AtArv
	4+0albwM0GuZxeAHDWzqQ8FBd6gaBd7gYV3hRvKQdnlY+pjiXrEPU2i9C5Y2q8u3QGjtNmf10dC
	X0Xnc+VirGfU9rWUS8Zu5kkP84405Vj590yFu57RhGzDdwVs2vv7tuhj9Q72vtsbDexmzXIlFU4
	B3rzz8sWbLLiEkM+4eWbVfrjPHgSUEfNCGhE1z0Cx764hSEQ6Q6q8W3tkMJTGNkENNfbwXHakLR
	ChxqESr8JGqupuMjlsCI7DCfTmw937Zci7ghpDovPhNttFC9dL1727LpaSUfdC3XBwp7XIqb+c2
	5PS+aPOsJQhE7R2fdNPU0tulwUZxff5EDyU9pkNMlC2QrIrjlfkUYg24GawB1UOwPhzF7a+gCu4
	Mu1Odxm3UA1OUyKIQtWTpqkICE9uhA+63BtrFMu9pUHS0XySNVu0iMhe6npFiz2O7zzhRirR77C
	JWJWIRCPf4N+ZZrFEONuUh8hIl71Mml4TP8RSimke7zdaDwj4tpbljNGe4hHdG8on5rTax9BwLv
	g==
X-Received: by 2002:a05:600c:c107:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bdcf85bd45mr220551925e9.1.1798384933324;
        Sun, 27 Dec 2026 07:22:13 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm621942025e9.9.2026.12.27.07.22.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 07:22:13 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] powerpc/64e: Make KUAP work again
Date: Sun, 27 Dec 2026 16:22:10 +0100
Message-ID: <20261227152212.24084-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KUAP has been off on 64-bit Book3E since v6.6, and the TLB miss handler
of the e6500 never had the check for it.

The order matters. With only the second patch, an access that KUAP
should refuse leaves a TLB entry on the e6500 that is valid for every
process.

Tested in QEMU with corenet64_smp_defconfig on e5500 and e6500: LKDTM,
the usercopy KUnit tests, huge pages, two CPUs and nosmap. QEMU does not
emulate the hardware tablewalk of the e6500, so I added that locally for
the test. I do not have the hardware.

I also have a small test program and can send it to the maintainers in
private.

Josef Schlehofer (2):
  powerpc/64e: Check for KUAP faults on e6500
  powerpc/64e: Enable KUAP again

 arch/powerpc/kernel/cputable.c       |  7 +++++--
 arch/powerpc/mm/nohash/tlb_low_64e.S | 13 +++++++++++--
 2 files changed, 16 insertions(+), 4 deletions(-)


base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.54.0 (Apple Git-157)


