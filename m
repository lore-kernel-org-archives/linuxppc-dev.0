Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93799606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 16:58:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YffCKP2X
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp5wY6b8Wz2yMK;
	Tue, 15 Dec 2026 03:58:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797267501;
	cv=none; b=dX9d07sN4VqCMpHYAtJ8OgtWwV+xmtRTjeViLsJMlDbGWzGVUAga73bwifKx1dYAQBMSKoEqFrxRITygrcWHnp6Y/Ov7ihx692S/2RhV5eqZAYWEpHJdypzbz/j8y9Jlw1GvEDJvt2YXnY2xMZjIdJIODMFjzU5Qgr3zKbbMIDKqzNSPgrCllq5D9AqqWANNbD0obLyoMyXi1jNV4dYitzvQXQOELNEgNPrAJlNATK0LhEnS+m89h7mLRwVslMRxG4EZTo7wb+6+PIV4W7OdAgpvdzoPvqPSNmA6vOALIMqJspbw0uL6KIcE55b22q8w08Nju75+6ByMYm58lcWyYg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797267501; c=relaxed/relaxed;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=fCJ6O4bzda93uqjZT0s+jU0juGdwIRmNyP6b74JfGuUT2P+0b791prMrRJUfEpV5uhxSGpfygKmQRylcW3pQP4iNvsVy2uXBY3j3NH6cHLQtFeer5f5ndhsDAduBPseQ+b1M/nY8J2OZzU5y0MKEuF6pQaexa1w/+1Kuvg1X6J9fc24TCvGVn6uGQ1MrH4nWogVctR+S7nOVtTm8F2UxTuWqODwtr+Y0Fjw+JZW/Owja2XgBVbY7sHm1ikKjFsjxL4/zPAVFG5caKtVQ5UFNOPxb1rAUqAKh7laLnnUAl83JZ69Jf4lnmfJbpxEC8AJPWidrxUejpWJ+9rshWoyPfg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YffCKP2X; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=netdev-bot+sinfo@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YffCKP2X;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=netdev-bot+sinfo@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp5wY1bdsz2xlh
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 03:58:21 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B845B61F9D;
	Mon, 14 Dec 2026 16:58:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 021A91F00936;
	Mon, 14 Dec 2026 16:58:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267498;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YffCKP2XsTazLfLbV4PTxL+hOYujvoHhdKiZljptplLO9246CITkNV795zhA14lOu
	 oHeX/RUNEVvoM3G+v4nt2qJHWsIzWN2putDhku92hLs0Ah4Aa4oWFTiuJg9dtIYjNy
	 x1Y6GkcZOhc/E7nC2JkKVcDM5ldbNbHNJT3ERHz7tgMU3LldotGP5pYkPneYj/nLFe
	 3ySHIvvp6vacvFnEljrfRxQimbWZBMwUPN4nsDTVnlA54CXLgh7D7E7NGAJZGs9Or4
	 nKVCTJVEitLSJZV/j3Du/EsXor7B3UempnUo2aLBrqzq+tNO5wpMNnF3kseAS0aEKI
	 6dr3WhNkBpTKA==
From: netdev-bot+sinfo@kernel.org
To: Ioana Ciornei <ioana.ciornei@nxp.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, davem@davemloft.net,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, chleroy@kernel.org,
 linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH net 0/3] dpaa2: assorted fixes
Date: Mon, 14 Dec 2026 16:58:17 +0000
Message-ID: <179726749754.3294.5401986536800406742@kernel.org>
In-Reply-To: <20261214165246.4117056-1-ioana.ciornei@nxp.com>
References: <20261214165246.4117056-1-ioana.ciornei@nxp.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.

