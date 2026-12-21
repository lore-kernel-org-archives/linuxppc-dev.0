Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC484606A336
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 23:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJhvEo1e
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtZgW0nhyz3c95;
	Tue, 22 Dec 2026 10:47:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797896855;
	cv=none; b=eOBdQObmj5rdC6CXucb2jyG6Zpffv8YfqW4FXs6gUbxUJT10Z7jOnzQZ9MjBUURaoycIChWlRDlzKlTopoJpXr2HtZgFOtXTfiPn90ri/VCA5uBN7NsIYrKuIyqwF7M1kIJMcMdV20kBkmSO0Nx/abQpUiKqPg3aI3ev4Sy3+xxyHPD2hZyTLmDH6f/QoE87zZ+r5Q+dqTwHEBGMPcTH/Ogm5dceiJRekDEKU9Vw1NMgnGljjmatOm031PwG3JIOdPCJDUFuxRN+sANRwiRlzs71TiguGHA4y8fqnpCYxLFNSPx5HNSBUJJFWrzWUcfT62PEZY36eD+HlG0EjH+YOg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797896855; c=relaxed/relaxed;
	bh=b4Hjcn55lVd4CkT6QnCPlRCchCw5Mk11pE3RGslEr1Q=;
	h=Subject:From:In-Reply-To:References:Message-Id:Date:To:Cc; b=BYPXwbIAsEzkf5n/i6B8UvPGYpisFIoYHF7+ETHT2zk1ih4aSjPDjHyEfy4ysm9A4nCqyqkHaFrUoxtdsX8Q9PWB+Rh+1ksyYtmrKw6w48LGS1XZimvqiEES5SD6BADySJ2HitR2WrnoYUwPN7n5wjLVfvbTctjhMY+bVMcAwaQa/ON65jY0xYE715Q7DAYnvBeuibMkoZuKnkTCWQc51m8om1lTUawGD8XwDtn48+r8uSkMr/WnJBjdF7elp1Rt8ppk3yen8TVo1+AVZO7L8l9eGbMca5Tsi9PUeD4RqCZlSnbuE6wjAktYUs39KWrs2jJKIrDc7MxEeznwBbFUBg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJhvEo1e; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=pr-tracker-bot@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJhvEo1e;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=pr-tracker-bot@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtZgT62Jhz3c90
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 10:47:33 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 15882601EA;
	Mon, 21 Dec 2026 23:47:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B87551F000D9;
	Mon, 21 Dec 2026 23:47:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797896850;
	bh=b4Hjcn55lVd4CkT6QnCPlRCchCw5Mk11pE3RGslEr1Q=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=ZJhvEo1etdQKa0ufvAD4aY16Mz6IvZspNC4q1XQbDmKf6R3m0TvG23FRHShGJjczB
	 wwatDtJ2cf3Gw459X/3/O9aSq73MchDtdGDdqDanQsjp//o//xYsaN4SDsiFsZpBYQ
	 RpyXrWHGFTZx8VsoUaMImLIwrJdoNje0pN7gSaRkIUETkql38LitJWoS2BWW2YdE/6
	 uOVwgMXYLWQIHEAlvm/1Sfm4j4RisS7bcFyrZted9dysdfsAcuE59DEQ0r9RqfDCRD
	 /5fuyFhflHJXUYXQXS/VUlT3ow/wbB9Wxs35dGU0C0v0cHLu6+X0gsA+vMEO8HyRcg
	 KvOdlVvLSYCIw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACC8B3808236;
	Mon, 21 Dec 2026 23:47:30 +0000 (UTC)
Subject: Re: [GIT PULL] Please pull powerpc/linux.git powerpc-7.5-1 tag
From: pr-tracker-bot@kernel.org
In-Reply-To: <37c1b28b-db60-4621-948e-405169f4ad37@linux.ibm.com>
References: <37c1b28b-db60-4621-948e-405169f4ad37@linux.ibm.com>
X-PR-Tracked-List-Id: <linuxppc-dev.lists.ozlabs.org>
X-PR-Tracked-Message-Id: <37c1b28b-db60-4621-948e-405169f4ad37@linux.ibm.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/powerpc/linux.git tags/powerpc-7.5-1
X-PR-Tracked-Commit-Id: 18aa406c518c80e1665c73b7295b7c7a4e296a17
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: ec4e0749e35703e078cbda5103fc050801c33de5
Message-Id: <179789684941.461897.9934469794782481256.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 23:47:29 +0000
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, blum@kernel.org, bwiedemann@suse.de, christophe.leroy@csgroup.eu, enelsonmoore@gmail.com, fourier.thomas@gmail.com, gautam@linux.ibm.com, haoxiang_li2024@163.com, hj351016@gmail.com, hppiscas@163.com, julianbraha@gmail.com, jyoti@linux.ibm.com, kmehltretter@gmail.com, linux-kernel@vger.kernel.org, linux@roeck-us.net, linuxppc-dev@lists.ozlabs.org, manuelebnerli@mailbox.org, mattst88@gmail.com, mkchauras@gmail.com, mpe@ellerman.id.au, msuchanek@suse.de, naveen@kernel.org, nnmlinux@linux.ibm.com, npiggin@gmail.com, passynkovsteven@gmail.com, pbonzini@redhat.com, peng.fan@nxp.com, pepe.schlehofer@gmail.com, rdunlap@infradead.org, renzo@cs.unibo.it, ritesh.list@gmail.com, rosenp@gmail.com, rppt@kernel.org, shivangu@linux.ibm.com, srikar@linux.ibm.com, thorsten.blum@linux.dev, vkoul@kernel.org, Shrikanth Hegde <sshegde@linux.ibm.com>
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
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

The pull request you sent on Mon, 21 Dec 2026 16:07:04 +0530:

> https://git.kernel.org/pub/scm/linux/kernel/git/powerpc/linux.git tags/powerpc-7.5-1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/ec4e0749e35703e078cbda5103fc050801c33de5

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

