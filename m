Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 586A7606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 03:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ozlabs.org header.i=@ozlabs.org header.a=rsa-sha256 header.s=201707 header.b=J/33DIAd
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpzlQ5cT4z3cJQ;
	Wed, 16 Dec 2026 14:23:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2404:9400:2221:ea00::3"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797391410;
	cv=none; b=aAJ3xMtkPZy1SAksKwTY/1NDR1Io002zWy40IK6V3N25pduQvVLAAqgcjGkrnKm/ln66zhlwMC4SRrtnTgTHiF1rINR/bZUF7rxhhEOwqzM1Jkxq9d5RX7pXSY3WZabTQMBURxIH2WY8CUqrgcanao+Q3yZ4tWi8P8quXArHiFcPJhJDOb44EWg7nmHs41rC+XfiIl0+e+FdKHv2LrI52RnPhdpdFaVuSl7l1J6gfPo5oLzYazLDMY1vKlCJEd/ICZQ8tQTcJMeVNjQ3MW9GZhah6nFiYzgYp0RFAJvd2ARxbO90gRtbCbY/uqEtDiKyMu0zgPUECMNNnSXLFibE5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797391410; c=relaxed/relaxed;
	bh=NNiy6mL27LRZCX+xU+/rWu+Vy9g8ssaEwcjCt/LN530=;
	h=Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:MIME-Version; b=bXUOUNaepWyNtvY16oDJxxe4RKb9kd5pxbpINZy4X3N6OIJxrPzZDB3AzQNO007PW0M9FVqyE5lGrbPUX9QZmlJG2HMgLUT5Ln2dNKNGOL3fOSHswdu86Fm9PiQUCXsZLDXc7j31EjF1yAzIFjiO1uMh5U/fu6aVKf9yg/oEpyoHDbmSvIVoW8kbOA6hUkYEVmDqqIB63Se+GRrYXADHuCUuRXpySTCIE1Vt499d4t7fXv2uVKwwFeo9g+/LM9ip5onR38k+UwfiQI10NTZKKg3DfQBUM0/gwUs0hWjdubMqrbmFPBPdJJFVERbFooGrAfEtrO3EHqTSDeWcaBjWXQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=ozlabs.org; dkim=pass (2048-bit key; secure) header.d=ozlabs.org header.i=@ozlabs.org header.a=rsa-sha256 header.s=201707 header.b=J/33DIAd; dkim-atps=neutral; spf=pass (client-ip=2404:9400:2221:ea00::3; helo=mail.ozlabs.org; envelope-from=jk@ozlabs.org; receiver=lists.ozlabs.org) smtp.mailfrom=ozlabs.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=ozlabs.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=ozlabs.org header.i=@ozlabs.org header.a=rsa-sha256 header.s=201707 header.b=J/33DIAd;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=ozlabs.org (client-ip=2404:9400:2221:ea00::3; helo=mail.ozlabs.org; envelope-from=jk@ozlabs.org; receiver=lists.ozlabs.org)
Received: from mail.ozlabs.org (mail.ozlabs.org [IPv6:2404:9400:2221:ea00::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bit raw public key) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpzlP1v2tz2yjV
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 14:23:29 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ozlabs.org;
	s=201707; t=1797391404;
	bh=NNiy6mL27LRZCX+xU+/rWu+Vy9g8ssaEwcjCt/LN530=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=J/33DIAdGJdDbn9u9z7KcvNgdD4XUbz6yyjbccoVob94X/8YFfxoeSd9PsNkCm96v
	 WAmpqFfatd5yhsM4+svX+04tJi7wnW6YpnU3AkmaIaoh0kXgJTPv7fYCciwHPwf4Jk
	 MPR/adOhuzpafS+RfxWBkODAG1CBJrOLd09eseVFulwJ+oKxwoZTWOIQWBlkm5U3x+
	 4L+++DnH2VO6L/XpRNQUQpIisOBhMVj/qyeOCZYdFf4LgbA4b+1L+Z9/yrE7y2Hdlp
	 7wA+l36nn2NfeIuWiGUBcUd/B+TMF67RdXfmkvA6bO+k8g7Ixx3Yj/uMIOnkPfwzWC
	 oNRTXj6JF7OGg==
Received: from authenticated.ozlabs.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(Client did not present a certificate)
	by mail.ozlabs.org (Postfix) with ESMTPSA id 4jpzlH5H74z4w9b;
	Wed, 16 Dec 2026 14:23:23 +1100 (AEDT)
Message-ID: <c63e11a819ae5b0700d577c0696d85e7d808b586.camel@ozlabs.org>
Subject: Re: Ozlabs patchwork very very slow very often
From: Jeremy Kerr <jk@ozlabs.org>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Stephen Rothwell
	 <sfr@canb.auug.org.au>
Cc: linuxppc-dev@lists.ozlabs.org, maddy@linux.ibm.com, Thorsten Blum
	 <thorsten.blum@linux.dev>
Date: Wed, 16 Dec 2026 11:23:21 +0800
In-Reply-To: <ae23692a-afc7-4c10-82b6-3af032c66355@kernel.org>
References: <8f6e5825-9468-4499-9bbd-4588a1eccc94@cs-soprasteria.com>
	 <13ad3474-77c1-4edf-9d35-5af102bf7d43@kernel.org>
	 <9f14b4080d6581db6ccdd61dd0fef938d79ff10f.camel@ozlabs.org>
	 <ae23692a-afc7-4c10-82b6-3af032c66355@kernel.org>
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

Hi Christophe,

> For some time now, I'm facing a new problem with patchwork. I very very=
=20
> often get a 502 PROXY Error with below text:
>=20
> Proxy Error
>=20
> The proxy server received an invalid response from an upstream server.
> The proxy server could not handle the request
>=20
> Reason: Error reading from remote server
>=20
>=20
> This hapends after the Anubis query has succeded, so it is unlikely a
> problem with Anubis.

This occurs when we hit application server connection limits; so
clients that have passed the Anubis checks, and the request is being
handled by the patchwork application server.

I can bump that limit up a little, but we do need to be careful on
hitting machine capacity there.

> There are days it works, but the problem occur more often than not.

Do you have any detail on that? I do keep an eye on things, but a
general time and/or frequency (what is "very very often"?) would help.

Cheers,


Jeremy

