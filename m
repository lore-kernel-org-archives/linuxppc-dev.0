Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D273606A339
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 19:16:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cs.unibo.it header.i=@cs.unibo.it header.a=rsa-sha256 header.s=virtlab header.b=Z+PBIjpB
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfnXy1XSfz3cPw;
	Thu, 03 Dec 2026 06:16:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:760:2e00:f0a1::32"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796238962;
	cv=none; b=T/fWFfiCLohrTl9I+I4udZCaUMCv8StgBEnJY0BVPzA6wq226+q/ZJwhSL8NHzb6kOkaho2Wt5GRa6WZfOH250nUsotuXOhhTfJRNarSjwSKeSqUA02nOw6EGpeF2IuFIeEsHC94w6jJnYOcbb8ZjXJSHRZ4nc61G5LCx3FFMDTX7i8LoqGnwuJy8pIFezxFok/baP2wKR5LyeCH7BGdAUhmnWefLx/5azaQwS7nIG+w0DWmBpH3LVb6noKBPYnCKdyl5lIHCO1LgXgqPDM2LA14eydDadQ5Iy02W4Pg1ADy7H6PwPJ/JG8Lo4VOVexIboAJO2GLGBSXjFUJyxB/Zw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796238962; c=relaxed/relaxed;
	bh=GzrsdbFczT1WZVpjek6tjuSCtAkfiCzrysNDgUBF3ZY=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=AtTf1R67M3Awj1wEmgGIi0V06ueMWQlLNaPyv8LhNGS3I38s6rmLj17dLa5iLh+7WjOQjG8n+MVQ2INgpzjs2mrPcAIY735Dvv/EZZ5QhjapG3JY9dUkZaU1G6UIUB3Z1Cbcqh/Fx5gKR+LPqHkJJhh9jpm6787Ng3XL/0q2ZupA/iwBALWe4xCdOVnq5VrslCC9PN9AresRUCYKplBJgetgpj96z2VnOesnGkXGd3ZpR2WX9AlPslzuskUtLTnaa9c78AHOajT0OzU0NQiQ7kNGQXD3jjXkgngYJwY/Tc5fHfNBVp6g+SKLusgb9i6OAnaHccqsTbnDhLsTq8iW+A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=cs.unibo.it; dkim=pass (1024-bit key; unprotected) header.d=cs.unibo.it header.i=@cs.unibo.it header.a=rsa-sha256 header.s=virtlab header.b=Z+PBIjpB; dkim-atps=neutral; spf=pass (client-ip=2001:760:2e00:f0a1::32; helo=mail.virtlab.unibo.it; envelope-from=renzo@cs.unibo.it; receiver=lists.ozlabs.org) smtp.mailfrom=cs.unibo.it
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=cs.unibo.it
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=cs.unibo.it header.i=@cs.unibo.it header.a=rsa-sha256 header.s=virtlab header.b=Z+PBIjpB;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=cs.unibo.it (client-ip=2001:760:2e00:f0a1::32; helo=mail.virtlab.unibo.it; envelope-from=renzo@cs.unibo.it; receiver=lists.ozlabs.org)
Received: from mail.virtlab.unibo.it (mail.virtlab.unibo.it [IPv6:2001:760:2e00:f0a1::32])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfnXv0pZLz3cNY
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 06:15:57 +1100 (AEDT)
Received: from cs.unibo.it (unknown [94.32.99.206])
	by mail.virtlab.unibo.it (Postfix) with ESMTPSA id 6AAFC1C007F;
	Wed,  2 Dec 2026 20:15:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=cs.unibo.it;
	s=virtlab; t=1796238949;
	bh=pydFsP4LGhLDQCerH1mytiBkJRDYN17N7Lw8yXpAqx8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Z+PBIjpBAa1TEA8RLlQE9UjMgiW6wa7g4eDYuox8MVGw2i+jx52liGNi7XJeths0Q
	 ubCSzv4VtD0bHUl0ShKsJmH3GwYXwkFi9vnIMWErijFdfJPisrgzFePGN4l+KjiudJ
	 TRSOnCaIFqmRhA9HFhpKKZ1yDOCZ3tc+WAZGHR34=
Date: Wed, 2 Dec 2026 20:15:41 +0100
From: Renzo Davoli <renzo@cs.unibo.it>
To: Athira Rajeev <atrajeev@linux.ibm.com>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Michal =?iso-8859-1?Q?Such=E1nek?= <msuchanek@suse.de>,
	Mukesh Kumar Chaurasiya <mkchauras@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Thomas Gleixner <tglx@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	"Dmitry V . Levin" <ldv@strace.io>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] powerpc/syscall: Fix the return value of skipped
 syscalls
Message-ID: <axBuXVJ8gGiiKCsB@cs.unibo.it>
References: <20261030084926.1068384-1-renzo@cs.unibo.it>
 <4982526C-FC5B-444D-A472-41F5A5FE39CC@linux.ibm.com>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4982526C-FC5B-444D-A472-41F5A5FE39CC@linux.ibm.com>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Athira,

thank you for testing and reviewing, and for the perf bench seccomp-notify case.
It is a good real-world reproducer of the problem fixed in 2/2.

  renzo

