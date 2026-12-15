Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA94A606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 09:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VFJg/K7f
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpWVS0zMLz3c2h;
	Tue, 15 Dec 2026 20:10:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797325840;
	cv=none; b=b0X4fkLivyfqBkQSA7y1vGupf1SXrPI01+9IH2RXLFX5o3875S7K4KR8s72t19vlI25u0Hr44i/BAiL3kDaFSSas/ugQ/JRzv/lE+TC0ECoI3/gzPSIRzDQm/UKX3azzPRaUAH7umk/wDu7Pr6wqyCGKDtXSpM0yN7wQ0jvAg29LOC5MpTUKfz7Tmcw0cJGBSoqztVIVHZ5/Rb5RYIisqBWTW/1y1pvKm7K/TPkOI6hs2O+l+k762QTaGG79BuH2YOmjwTXBBztMe5gBLwtr6tmPyqyDQzK+ffzRQDOMnfaIRaDowcc+uVz/p7/YQHoFCDeZz84iA00WFQvlF/rIEw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797325840; c=relaxed/relaxed;
	bh=H8Ov6gxdzt6rcldTmAUdvca0hNRo+Nt/mEXF9+PgJ2E=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=K8/4YYnnFXdV2avLnuVvqVYEV+0g6e8b4lo+LQ63F6Zs+qBHKwvknQyl8253ywxTXEk/a8x2GsAnytBoLAU5vaY0QKU9stjQf7gujSgd71940jlbi0aT+m4LRHfy6EoZSn8zTJPxeAICDFU+5JZhkUZyJK3G4joUwog/1r4SnWz1eHXoyn8v5jSR8mOKEwwr7BKoxIaFVQZ86gd88XHq47XSA3a9AD8vdYpIuqxdtrB4aOjLwEuIQYXVhNU5nLVnDjlbMLdaLtw10/HQqJZp3+dorX7BBl7aE/JqjIy+wYM0U+Bbnk9yRp9wsx1mJWln4NxwEfAlp+sK6coy9eVrhA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VFJg/K7f; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VFJg/K7f;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpWVP5y52z3c1S
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 20:10:37 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ECFB86128B;
	Tue, 15 Dec 2026 09:10:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3612B1F00936;
	Tue, 15 Dec 2026 09:10:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797325834;
	bh=H8Ov6gxdzt6rcldTmAUdvca0hNRo+Nt/mEXF9+PgJ2E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=VFJg/K7fmKtFMbeMUMyBZpbO2SwHfFY3eSy6KX2GAePuNwbNTjxENHeyLEOnxfyDw
	 Cu3Uh1+UhXEFl4t5VjSB3mJej2730nWkX5M9pFvKFGnSo0F3Zsuk2aEpkqO95Ueqva
	 ioGqm47MXqLXulA3JKsqLuCNRPPxMt5yuaiasAeTWYfDpopMe/K4U82G5bqubarkAn
	 GrS5e7zFT+UdJYT0o8JibmFltjUCf1cpl91hdF5/VZFP/9D0rVR7tY/xrtfnmhSXL1
	 91M4hRpMXBKUeU8J1G+8Vn2pafGqvO1UqEZho3uNg5/ReMd4MVMuPO5hddvzcyBMT3
	 kBkFn98FH+SnA==
Message-ID: <ae23692a-afc7-4c10-82b6-3af032c66355@kernel.org>
Date: Tue, 15 Dec 2026 10:10:29 +0100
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
User-Agent: Mozilla Thunderbird
Subject: Re: Ozlabs patchwork very very slow very often
To: Jeremy Kerr <jk@ozlabs.org>, Stephen Rothwell <sfr@canb.auug.org.au>
Cc: linuxppc-dev@lists.ozlabs.org, maddy@linux.ibm.com,
 Thorsten Blum <thorsten.blum@linux.dev>
References: <8f6e5825-9468-4499-9bbd-4588a1eccc94@cs-soprasteria.com>
 <13ad3474-77c1-4edf-9d35-5af102bf7d43@kernel.org>
 <9f14b4080d6581db6ccdd61dd0fef938d79ff10f.camel@ozlabs.org>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <9f14b4080d6581db6ccdd61dd0fef938d79ff10f.camel@ozlabs.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jeremy,

Le 27/07/2026 à 11:42, Jeremy Kerr a écrit :
> Hi Christophe,
> 
>> Since some time now, I regularly observe very slow response from
>> patchwork, to the point that my browser times out before getting a
>> response from the server.
> 
> I've just had a similar email from Maddy. Looks like we had a large
> number of active TCP connections, hitting Apache's listen backlog limit.
> 
> We had a batch of this happen a while ago, mostly from scraper loads,
> but was resolved with the introduction of the Anubis frontend. I'll have
> a look into what's causing the more recent connection floods.

For some time now, I'm facing a new problem with patchwork. I very very 
often get a 502 PROXY Error with below text:

Proxy Error

The proxy server received an invalid response from an upstream server.
The proxy server could not handle the request

Reason: Error reading from remote server


This hapends after the Anubis query has succeded, so it is unlikely a 
problem with Anubis.

There are days it works, but the problem occur more often than not.

This is really anoying. Is there anything you can do about it ?

Thanks
Christophe

