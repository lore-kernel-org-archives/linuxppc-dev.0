Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 230C0606A32D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 10:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=KcEBWI3I
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jksdC2Q8Kz2xlq;
	Wed, 09 Dec 2026 21:33:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796812431;
	cv=none; b=ONkX4DR2W1TLZxMHCWS7l9v8D+ogIJ58ZCP/cab0/+0zKuViR52dzjxkDrvC8NVtiD6FeM2KGLoTRiKVPZ80vIs7IYuP58GgC6MMwLgPlODtgUcc5DBo8XCldrgkCZfDR18RldBzQE/eVlmZ0ju0A552m+A2YC4bI/mp9LHwQQuV1vG0s9pBMn8EMvHgMKv58Je5RpqegV3SpMkjzhKr1Xc0oVAYyHKnDisEdyGMf3Z9nShxLUarKDufpyz4Nz/2GEvTp+VB985V9kn1m485PG1tQbO4kD6aTB5pCIt/gYvv3owxFYSh+i/5BYJJKQLaWXRlgQ5cgQNLCkxgGs+62g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796812431; c=relaxed/relaxed;
	bh=oqVhZ1hGs/z0YJ4Jn4x6BSxV0oeBaTLsAtslau5N3ZU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ZFx297TQPWJyT4o3db8IeL8oUphFZlSrC+ULimfTb1vvlxCH1oKEF8b0rEfPs8BR3VFPRlnddxER5spNlTdIxIzhmo+noi30txP+vQ8ek7vboyexf1ftZM5v/YfjQsiSYumsM3RsgqeNaPpSMfFdsn2aOWQTBs5CJXgeKnKFXOCYK9Lv5qTh3LpN0DCSL9lS1Zec7lxIO9OqlWrJpDHU3T7qlp70ODjMZuB+8kfGPxHX/GEbRBrFPCLOaOt8YV992Gmpk2KmivDvogvUh2yuJkVO+8MycLtJ13tsQ78S/3NeCQx6awS8BV3ET3CWHz4aa0SQKN+w7KesvDQVGvO9cg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com; dkim=pass (1024-bit key; unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=KcEBWI3I; dkim-atps=neutral; spf=pass (client-ip=111.22.67.151; helo=cmccmta8.chinamobile.com; envelope-from=zhaofeng2@cmss.chinamobile.com; receiver=lists.ozlabs.org) smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=KcEBWI3I;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=cmss.chinamobile.com (client-ip=111.22.67.151; helo=cmccmta8.chinamobile.com; envelope-from=zhaofeng2@cmss.chinamobile.com; receiver=lists.ozlabs.org)
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jksd73kKKz2xlk
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 21:33:45 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=KcEBWI3Ico+YpQXoI6ckEfYugaX09j9Sxgejzpz9JOkACLEb5jDTCsmM7W6fhR0XAEExizLTkBG2L
	 l90uWnYmbGFXe6qctaXdNO8OeKZ4DfyImR36yTEUIf5VS+atfyqxS8OPHYqOWfLib/wmtJKVggKSLg
	 aykvRi2GBhUdJwbY=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app06-12006 (RichMail) with SMTP id 2ee66b192e81dd1-9ddc7;
	Wed, 09 Dec 2026 18:33:39 +0800 (CST)
X-RM-TRANSID:2ee66b192e81dd1-9ddc7
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from Z04181456177947 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr03-12003 (RichMail) with SMTP id 2ee36b192e81096-56c90;
	Wed, 09 Dec 2026 18:33:39 +0800 (CST)
X-RM-TRANSID:2ee36b192e81096-56c90
From: Zhao Feng <zhaofeng2@cmss.chinamobile.com>
To: Christophe Leroy <chleroy@kernel.org>
Cc: Zhao Feng <zhaofeng2@cmss.chinamobile.com>,
	Li Yang <leoyang.li@nxp.com>,
	Roy Pledge <Roy.Pledge@nxp.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] soc: fsl: qbman: fix OF node leak in qbman_init_private_mem()
Date: Wed,  9 Dec 2026 18:33:35 +0800
Message-ID: <20261209103336.95-1-zhaofeng2@cmss.chinamobile.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <51da26a4-4a12-4e59-946d-3f54a9ded957@kernel.org>
References: <51da26a4-4a12-4e59-946d-3f54a9ded957@kernel.org>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 07:59:38AM +0100, Christophe Leroy (CS GROUP) wrote:
> I have the feeling this is already fixed by
> https://git.kernel.org/pub/scm/linux/kernel/git/chleroy/linux.git/commit/?h=soc_fsl&id=a8404977c6f938435e88f6d3e17a21c1b4c05413
>
> Please confirm.

Confirmed.

Commit a8404977c6f9 ("soc: fsl: qbman: Release the private memory node
reference") fixes the exact same leak in qbman_init_private_mem(): the
mem_node reference obtained via of_parse_phandle() /
of_find_compatible_node(). The __free(device_node) annotation covers
every path my v2 handled with the out_put label: the
of_reserved_mem_lookup() failure, the reg-property insertion errors
and the successful return.

Please drop my v2; your soc_fsl branch already carries the fix.

Thanks,
Zhao Feng



