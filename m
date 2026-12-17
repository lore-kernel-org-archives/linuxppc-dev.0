Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3097606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 01:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ozlabs.org header.i=@ozlabs.org header.a=rsa-sha256 header.s=201707 header.b=qcFPRwkc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqXXK10Qfz30V2;
	Thu, 17 Dec 2026 12:00:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=150.107.74.76
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797469249;
	cv=none; b=ggebVD7+Fiu0RgJLaastCWgF8XGfvEPrC0a5aHW76C5ntmWWPLegJRSp+INBSPTKiIw9974jzHenZ+rYLkpSkkn7O9MRz1CyW4jzy8TFiwN6Eh3G+PnjWFfuYg3prCYqlT8ghZDMnTFae/4HEoNnNI8E6jwGSaeN33LNKEqP1+pV3aWP6oVSkKBv2isXu43e7NOHLZpgMAv37njL+F+yM9qRleeUl1Ahgzmc43xtTdN99eT8BMifnrHuOKASCRDjhGb+CEVQlCa1+O1amO+CQnEkM3PVBX7Nb236aN2Ydf5eQ7qcPrekXSc7u9rNTK6veCJI0ZACc7BAdyft7XjEhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797469249; c=relaxed/relaxed;
	bh=+wN8XwpbNXUBiWcFT4t0pSpTObADpr1DwyYW54TQXuI=;
	h=Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:MIME-Version; b=jQx30BTj3ehhPNuJuhIa9qlV+9MUkgfjEdBr9A0NXwauVwiUZcbPdL6HbNOg6WCCJr480oMafjSUX61VbJ/k1BFhpXbZ4j0UMyh5gpB0tnWC0ibGcP4fMAI1zWrhmEw9vtUs+g0oe7zSDlOtYwcHhHJw/NXJ0t7QK9vbc3PkNjP6j+jh6YX0ipJZPceUl7AdkW+pGHwpz9eWMVeyIbDPUC5Gkv+YLpx2a6+BLlPDCskZ9fo0aIzZFtKgs6nEoDqPK8sjnMhZg1E+tA+B5koMcq76uaioYt3H0F0LRqHwraAtv5BsYpVxmqAO2VTifgJQ+KWqw0w+Wy0HtcVB68+uNQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=ozlabs.org; dkim=pass (2048-bit key; secure) header.d=ozlabs.org header.i=@ozlabs.org header.a=rsa-sha256 header.s=201707 header.b=qcFPRwkc; dkim-atps=neutral; spf=pass (client-ip=150.107.74.76; helo=mail.ozlabs.org; envelope-from=jk@ozlabs.org; receiver=lists.ozlabs.org) smtp.mailfrom=ozlabs.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=ozlabs.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=ozlabs.org header.i=@ozlabs.org header.a=rsa-sha256 header.s=201707 header.b=qcFPRwkc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=ozlabs.org (client-ip=150.107.74.76; helo=mail.ozlabs.org; envelope-from=jk@ozlabs.org; receiver=lists.ozlabs.org)
Received: from mail.ozlabs.org (gandalf.ozlabs.org [150.107.74.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bit raw public key) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqXXH58DBz2yPq
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 12:00:47 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ozlabs.org;
	s=201707; t=1797469247;
	bh=+wN8XwpbNXUBiWcFT4t0pSpTObADpr1DwyYW54TQXuI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=qcFPRwkcrBhb4ZLqXCYvbuSsqNSKn0NttXYvreehh79fzynCnpfr++6tg2oezisFg
	 DLOn9dru5mBPFLAXX44OSVADMYOjMlJtQ8l7EuOzY6Ints5eDHrAnbEXck/QN7pN9u
	 WJ/pKJaYM/dbTNmmSOePYmFRp7lxPNDSwvmtnTpS+UWybaSrypEGqi0u3ygVj3uoA1
	 OwHCoAuKIoayR57RgeIStsvquWX8L+0Anu8Sm21Buxn/4F88B51UZrHX1QfdgGqoV9
	 QHmyt8h+Hca8WsqYmpmEjKVy0jFKQqO2PLfNs2cgyNehVN9Od/rsKTPrICpAMEQlz4
	 qwK1OyUF6zmXA==
Received: from authenticated.ozlabs.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(Client did not present a certificate)
	by mail.ozlabs.org (Postfix) with ESMTPSA id 4jqXXH23ypz4w1N;
	Thu, 17 Dec 2026 12:00:47 +1100 (AEDT)
Message-ID: <a60e2944187d28793cb7bdcc892a9cb7ccb70431.camel@ozlabs.org>
Subject: Re: Ozlabs patchwork very very slow very often
From: Jeremy Kerr <jk@ozlabs.org>
To: Thorsten Blum <blum@kernel.org>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Stephen Rothwell	
 <sfr@canb.auug.org.au>, linuxppc-dev@lists.ozlabs.org, maddy@linux.ibm.com,
  Thorsten Blum <thorsten.blum@linux.dev>
Date: Thu, 17 Dec 2026 09:00:45 +0800
In-Reply-To: <ayMlgI0oVkMAXY-8@kernel.org>
References: <8f6e5825-9468-4499-9bbd-4588a1eccc94@cs-soprasteria.com>
	 <13ad3474-77c1-4edf-9d35-5af102bf7d43@kernel.org>
	 <9f14b4080d6581db6ccdd61dd0fef938d79ff10f.camel@ozlabs.org>
	 <ae23692a-afc7-4c10-82b6-3af032c66355@kernel.org>
	 <c63e11a819ae5b0700d577c0696d85e7d808b586.camel@ozlabs.org>
	 <ayMlgI0oVkMAXY-8@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thorsten,

> Most of my requests end up with the same proxy error. Just now, I had to
> reload https://patchwork.ozlabs.org/project/linuxppc-dev/list/=C2=A04 tim=
es
> until it worked and I got through. The error seems to occur at random
> times/intervals, but it happens rather frequently.
>=20
> Just my two cents.

OK, thanks for the info; does this look like you?

2a09:bac3: - - [17/Dec/2026:10:32:12 +1100] "GET /project/linuxppc-dev/list=
/ HTTP/2.0" 502 457 "https://patchwork.ozlabs.org/project/linuxppc-dev/list=
/" "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (K=
HTML, like Gecko) Version/27.2 Safari/605.1.15"
2a09:bac3: - - [17/Dec/2026:10:32:36 +1100] "GET /project/linuxppc-dev/list=
/ HTTP/2.0" 502 468 "https://patchwork.ozlabs.org/project/linuxppc-dev/list=
/" "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (K=
HTML, like Gecko) Version/27.2 Safari/605.1.15"
2a09:bac3: - - [17/Dec/2026:10:33:23 +1100] "GET /project/linuxppc-dev/list=
/ HTTP/2.0" 502 468 "https://patchwork.ozlabs.org/project/linuxppc-dev/list=
/" "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (K=
HTML, like Gecko) Version/27.2 Safari/605.1.15"

There was a high load of requests to the /api endpoint this morning,
which isn't currently protected by anubis; if that's causing the 502
errors, I can look into requiring user auth for the API.

Cheers,


Jeremy

