Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E28D606A31D
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 10:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbZV/Ucn
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmhrB6dXpz3cLL;
	Sat, 12 Dec 2026 21:04:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797069882;
	cv=none; b=T5ArPJzj4Ph76RNVzyIZ3RxWn5/VAcg4SYHSfwl3PeaugnJbktpX+I8AQIlwMSjyVDvjhFIHAGwWV8FURqav5+CgELTfCw8GHzIyn6hvn8nuSsvyL5fuoHIENXtzeoPBjzb5PV1c0GYSz8NHXbD2gE7N1A7N2FtYqm8ffWCtx7epp8aUWCC+DX/4a3C0xg7FbLA7L75PibDnb/pce2pSrtBIE9SiGlVgbieeTH8fOkhjV2FLrI1R7kKw+PdQmSuvDXk2aKWJby/RmwKoQXzzhuLNkIwcBVhwpnRBHFkdJ1JWLHkP7xHv+p7TTHTngwSXnZH+Vu6br7C9ojWjllsobg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797069882; c=relaxed/relaxed;
	bh=W4lt/XjSVsXnPJQ8T/Tz8fsLJGclOmqHpsYu5cjYWQo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=oI7d9rjctRc2Y4sFRxK1GuZbPBb22xEZiNV689inrM26DXnpycT+L0uWIEAnVzcLTpuP9XS8H9a0sla0+jnxcEebc8IfXLpb61QFqPsgPSTN8YqM+0ez6GAvnDvu6WkpSj9ZouylO0Qm3KxcRBLPTUxTN/o5J4CLK/Gq37d116zYkLtSexUJ9UgXnkF0yhORXp/dY6SxnEC0dYLSc8a2+WMBR4B9Op3ryMS6H1iaU/OGAtQQXTRpOH187oXsBQRIKHn9HVVVuP2fym80Y1OaBdVqSL1F92xdPAiKWSlUyr29tcoEAKSePQrfpXpaQgQzAx1+qjkCnx/BvuqTzy51aQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbZV/Ucn; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbZV/Ucn;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmhrB2rYJz3c3g
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:04:42 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 80E81618EC;
	Sat, 12 Dec 2026 10:04:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FAF31F00936;
	Sat, 12 Dec 2026 10:04:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797069880;
	bh=W4lt/XjSVsXnPJQ8T/Tz8fsLJGclOmqHpsYu5cjYWQo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kbZV/Ucn5e4Ej0MIu/j5zgPoAye6UntyiIOgHVnSleFyYpcddHBCzEJMh2j1y+C+1
	 YfmMjmsM02bfcke7Og6js2GBDvAAFOqaH5iSFuXDfAHawz3SO1wgUJ9h14u+hzS5Xc
	 h6dqrwcjcy7O7+CwBXH3pxefgVDk9CDdyv4rwROJ8gej698nb/R05qIsMpHB4VNQqv
	 4vGbEXTQnCcWAKfSbGKAm1cn4PJ8VCQw1UFQJttl3QM4RVL9vLWomWsSy0NwWrkE0w
	 lkFOCI1V57xKRtYX9VkIUU8sNCBQRZ6d2xfmGmGKGQ+7EwBJMhchtLnOe9htfCSUpb
	 xLwXElU2x4WeA==
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
To: qiang.zhao@nxp.com,
	leoyang.li@nxp.com,
	linux@rasmusvillemoes.dk,
	timur@kernel.org,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: Christophe Leroy <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] soc: fsl: qe: Disable manual unbind of the interrupt controller
Date: Sat, 12 Dec 2026 11:04:09 +0100
Message-ID: <179706983797.3104288.5277603167105914246.b4-ty@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130-7242f82796-u42-0@mail.sdu.edu.cn>
References: <20261130-7242f82796-u42-0@mail.sdu.edu.cn>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=617; i=chleroy@kernel.org; h=from:subject:message-id; bh=JtAU30VVDtFNbnSRWDTL2OXdes0oU1I0R4KTqOz6v/U=; b=owGbwMvMwCV2d0KB2p7V54MZT6slMWTLyqjbbb+37k63l7/Bgk75N0eXXytc/Xml+2pG9zQ9N W35NYqbOkpZGMS4GGTFFFmO/+feNaPrS2r+1F36MHNYmUCGMHBxCsBE3j9k+O/0NEHjxM3PqVnv 7wX+d+f5djeE47npiqBnJZNjU454bpzPyHC97tzkguIzt1+e22Xc8d010vryVg6Fo3e+O+3Z65j 3PZkFAA==
X-Developer-Key: i=chleroy@kernel.org; a=openpgp; fpr=10FFE6F8B390DE17ACC2632368A92FEB01B8DD78
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 30 Nov 2026 00:29:03 +0800, Guangshuo Li wrote:
> The built-in QUICC Engine interrupt controller leaves its cascaded
> handlers and interrupt domain active when manually unbound. Suppress the
> sysfs bind and unbind attributes so that they cannot outlive the
> controller they dispatch through.
> 
> This issue was found by our static analysis tool under development.
> 
> [...]

Applied, thanks!

[1/1] soc: fsl: qe: Disable manual unbind of the interrupt controller
      commit: 226776980cdb006676cb367e0efe6ce6598cd15e

Best regards,
-- 
Christophe Leroy (CS GROUP) <chleroy@kernel.org>

