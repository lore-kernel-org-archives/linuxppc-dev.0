Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1338D606A32C
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 20:35:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHinI6D3
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpphx5lmCz3cGg;
	Wed, 16 Dec 2026 07:35:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797366945;
	cv=none; b=UpefSkbgZIiUebetGcy0p0J0U7bEHOKsUlqyh8gRMHg/6EK/+LJKigY1PPwJw47dqOTKf3YRxh4yrE/Z0LjkEsFlQoVCkZkNSKDaLVYq1oa6fpkJcUHOtioCPUD1+l9OyGQrhSZ0i4jZKLbnP3D1YtVrh6dJuSZ/KXi/laqbgIJXJn13IzemRxGomC1jyDdi2SbOaDqkrki3VCuV3GXCFGHRuAnGC3dY7XcOdPfGyh/tcB1hJKgIBnihT4EH5gJH5blBYdKKGHxtb0ox+DLH2fNqvbHSZS/LDmiACPqveENtASzcdN4o+noSmCeqLHBqedoFVx8RwcdkTAO/tZHdbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797366945; c=relaxed/relaxed;
	bh=lv9L/r4gHDvhm7Dn8VEn17uVaJB//bDqeZk4lSHmQXk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=IyJuRlxQxooZJAdOj9DFfs0v5/YAdePI2Mi96VYbg/mDNWGiJHy8fTbpE2e30I7atv7/o/pYa+cxB/ZT3S/vob+TByynjQZej2vtjc6CsyrfjwXzCjg8UhOeVOIGw+m8A/yQDmbGc2SaEbzwUkBX5hovxtLn6Pxz6UTY4+ytgVFRlu/dMcPC+RymapFhyYUoVBFMT2UbLDJ6OSAkZMiCZArqmbYQ73YntilXlk2L5iCm/G+YKzzNIrb51ljitHw+ckS02ppX9vd1x5u4fU9ugYSvNm1OxcCdkWbj3e5b2ZbhCTHamtSrhZXPyq9RooTRL0MgpYfTrpFX4ICJqLAkHg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHinI6D3; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=sashal@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHinI6D3;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=sashal@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpphx1DMWz3c2h
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 07:35:45 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 83E7062043;
	Tue, 15 Dec 2026 20:35:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBEFD1F0156B;
	Tue, 15 Dec 2026 20:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366941;
	bh=lv9L/r4gHDvhm7Dn8VEn17uVaJB//bDqeZk4lSHmQXk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lHinI6D3QmLBdSLwnNvpKrDvIMEqu5zYruiHSckji0KN7gf96n/StuukgywSyQFlp
	 m5y2o8pDSzmecIMowNCfRNstL1j+UF+cJ3xUjVdf60KRZajR3lhiQ4qQFm0uQ3YGxm
	 5m6Y7vbsOBnwkxED9Da9WAKSLORYmeMlm/SVbkLOtabbV0OBeZZBI0hK9jUqxRJbU7
	 82QglCgMz0zdOT3ViPMDz8NrSaaCdCueTkmV64sNMtHDgFGVX9J6zNogGfHdKoHYgQ
	 nN3kFBcxzxlrJkSy75Ed4Or534vK8z86S+t5YmRNc3Z4ey4NwfNTJ+XbfTpWXkwRSW
	 MCQjYnJfbMb7w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Ye Weihua <yeweihua4@huawei.com>
Subject: Re: [PATCH 6.6.y 1/2] ASoC: fsl_asrc: fix lock leak in request_pair() on repeated hw_params
Date: Tue, 15 Dec 2026 15:35:21 -0500
Message-ID: <2026-12-15-1-daily-reply-0003@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215024037.2817460-1-yeweihua4@huawei.com>
References: <20261215024037.2817460-1-yeweihua4@huawei.com>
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Use guard(spinlock_irqsave), as upstream does, so every return path
> releases the lock.  This is a 6.6.y-only fix; mainline uses guard() and
> is not affected.

Queued both patches for 6.18, 6.12, 6.6 and 6.1, thanks. 6.18, 6.12 and
6.1 have the same leak from their own backports of the ownership fixes,
so the copies there point Fixes: at that tree's commits.

-- 
Thanks,
Sasha

