Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488D7606A32D
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:04:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NxzJJ4/w
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhr856Y9z3c3w;
	Sat, 12 Dec 2026 21:04:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069880;
	cv=none; b=jWYm/Ojwch9uczj7OhThIB9EMb338/Kn576f0YowgPwnfEoST8KncMvUY1rbRWNelbyg4rd+/NdM4jg+QTafBTBpjmmQGXOLrjLd8OGYqnF135OYtecI/vMTVVVOl5PrxoqPl3FwqHj03opZFK/7e3EUliNdpQVWQbtm4z0gHc7MzD+mG9vJc3zCQaEZJ3W+X6fS7xJ7gg8BHA9DXJwX/NCRfcGqqid/+wfW1cP9eBTZ5lhd3r7eyzoZ9pCMhnEi8/iFE/G3vJCz62S617sS6omG7/VyrlCL5aRspqmDIBD+3o8WsbWg3cFn7WrX5wfg1tsLPbDhlJSCTmEK/g9zyw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069880; c=relaxed/relaxed;
	bh=yAPBijqQGivaIFd+MIFzZ0V2Ni1e3bIawqMZRhRFCM8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=fEpnH2CkdJ9HfIMMYNJ+w8MfhreYacOwk1MfgXBthmN5L5pzJlql58h4A/ZkligHbSt0vvOjKSznxxCCJqs2PonK6es0MzBYYqBLsxORPKeKjYNkt1+HDlU3uvG4lBCVGe1IR99USOPNsqn+HZXUCZTdKLAR9S6XNHi7ky9Ta+Bb2IPnkUc8pdSInfo4Lajf0VfSwXRycbgU31vQqEjfm7xBoRJhFQKSuRsGT9xeG6aZhszyfByCDtqeHdyrmcznj7x5tP0GLcibLpssd6E4VFn2jKfqPGTfsZj2r3N0FtiZ6ix81iHP7cmdmR5AlSZK0ihkElC3CccNDOOU+pSiXQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NxzJJ4/w; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NxzJJ4/w;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhr80Y7qz3c3g
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:04:40 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4AC166186F;
	Sat, 12 Dec 2026 10:04:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5BF41F01564;
	Sat, 12 Dec 2026 10:04:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797069877;
	bh=yAPBijqQGivaIFd+MIFzZ0V2Ni1e3bIawqMZRhRFCM8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NxzJJ4/wcsQFiuUcPvDmwPUih4k2AKN47HjRznWuF1wrxEA5yFCEbBDuoCEwFsZtH
	 VdGOOKjOWQij/VN/MItt3dcJGa5m2B/LGVE/hIAKpfkqOH1sd75Kp0M4+gvA1xRKC4
	 Zc8ATlJwjH4e4ZL7TDRssGiTYXoDKkHaC7fkmMOi7g+hputRt7I51b2LcGxspPeDPT
	 E0+i0mdLKBdJHbXaN31WhFlJVRAUjy9SCo2JqnSikm34i+xUiNykYvswXqcuXy37Lw
	 kHD/y2qRVp4Uwmg+DJAjuDLrww+CWUDcYF5ADfZxdbPd7fXj//nvzE4DTS+pRMZSiC
	 KmWowGH8yq+LQ==
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
To: tglx@kernel.org,
	bigeasy@linutronix.de,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: Christophe Leroy <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 0/2] soc: fsl: qbman: Disable manual unbind of portal devices
Date: Sat, 12 Dec 2026 11:04:08 +0100
Message-ID: <179706983799.3104288.7322842636544330439.b4-ty@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261128-f81b700d6c-u20-0@mail.sdu.edu.cn>
References: <20261128-f81b700d6c-u20-0@mail.sdu.edu.cn>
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
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=openpgp-sha256; l=637; i=chleroy@kernel.org; h=from:subject:message-id; bh=z1NMWVEpCirpwSkzmegyelhECXnL9m3xrh1UPRs/nIM=; b=owGbwMvMwCV2d0KB2p7V54MZT6slMWTLyqhbTzgd/0nN/fav2vbk7xNtwl1VNXQs7YyvHHZee qdAaWJSRwkLgxgXg6yYIsvx/9y7ZnR9Sc2fuksfZg4rE8gQBi5OAZjI4aMM38N42fOmrUo9N7c/ PdKi9d7NwpMPwi7EqflP2Pfw/OKbhxkZfpdomAr919jJbMiYf32nVb5aurOMyKXrK3nO3Lv5y1a HCwA=
X-Developer-Key: i=chleroy@kernel.org; a=openpgp; fpr=10FFE6F8B390DE17ACC2632368A92FEB01B8DD78
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 28 Nov 2026 17:47:19 +0800, Guangshuo Li wrote:
> Keep the BMan and QMan portal devices bound while their facilities
> remain registered.
> 
> Guangshuo Li (2):
>   soc: fsl: qbman: Disable manual unbind of BMan portals
>   soc: fsl: qbman: Disable manual unbind of QMan portals
> 
> [...]

Applied, thanks!

[1/2] soc: fsl: qbman: Disable manual unbind of BMan portals
      commit: 48ccbc27753814a4483644c7f84845743b859f05
[2/2] soc: fsl: qbman: Disable manual unbind of QMan portals
      commit: 55127fbe393f19eedd6942737bd4e096ac263669

Best regards,
-- 
Christophe Leroy (CS GROUP) <chleroy@kernel.org>

