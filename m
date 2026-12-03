Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86167606A32C
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 04:20:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=YnJywA0Z;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=QgP0y99X
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jg1dC0jYDz2xGF;
	Thu, 03 Dec 2026 15:20:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796271631;
	cv=none; b=ha8RM+7nLu+xP0EXuuvpliHJQUqL2cF/ULXKWgWGBI0QS42Di0dvEU8v3YSc0JoU9NY45TgDmbxfOOoYY6PxpfWUe48YGxLKT0smyMoU3+X4/hHFRjw4P/Zf0ZjqFrXG3b3bKt68AtZk97WzZgnsEFXxE0c4t2+Ou/HhzAR+1BmNAJab0sm1O7IWV+PwLR3P8CnVslHH7VmmnyqBXxhFOXi4on7YGSH5FvoVg+9EDc/TjrctqxKyX0txuu48qm87jSg+QGIJ+3SZDxJEW0JjyugfttbmuUGGm0YgHe3PwF7RzlfIUCz+Fihb84j/mrjXLA+3SCbABxfp2BQm0wnFZg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796271631; c=relaxed/relaxed;
	bh=iQOzfUxo2DWMoOtLvxBZE8UrLAjw7onkZwnvVSopvqw=;
	h=Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type; b=MS3Pouot7cX0uzea6nCGyKssA5rOL4xthnv0Gi0IlzvxnaWHMI8aVzSKqMOnEBpqGbKe9uazsrZm2JKTqPqR3k1UACUoqXpFD/dshbpDdr63vFZU7cQfisLdHKMqpQyx8W0FmA4in/Hvn8dLp8AyDGbjCBxXv3fL8fDHaISLtSftYTQQH35WSQq9HDAjlEYuD4bMCq4qz2piDhrHgiAc7qgsBhz/WQeNbWmj/8rzYHHFSVMMcBQgmLMJ2h5Bv2VuyMeyP6sy+TddloXeGAxlT1T+89JhQvnC+11JdC8al3kzE4XzCwj564YDNaV0fYATprDHrGXE1PGTwhLXIBRfYQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=flapping.org; dkim=pass (2048-bit key; unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=YnJywA0Z; dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=QgP0y99X; dkim-atps=neutral; spf=pass (client-ip=103.168.172.155; helo=fhigh-a4-smtp.messagingengine.com; envelope-from=tomo@flapping.org; receiver=lists.ozlabs.org) smtp.mailfrom=flapping.org
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=YnJywA0Z;
	dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=QgP0y99X;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flapping.org (client-ip=103.168.172.155; helo=fhigh-a4-smtp.messagingengine.com; envelope-from=tomo@flapping.org; receiver=lists.ozlabs.org)
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jg1d94VPFz2xDD
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 15:20:29 +1100 (AEDT)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 34171140015D
	for <linuxppc-dev@lists.ozlabs.org>; Wed,  2 Dec 2026 23:20:26 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Wed, 02 Dec 2026 23:20:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796271625;
	 x=1796358025; bh=iQOzfUxo2DWMoOtLvxBZE8UrLAjw7onkZwnvVSopvqw=; b=
	YnJywA0ZFJLnB/+ld4NEXObNFFRWUcKp0ir0T7bofelOKbKImsFJ4ZuZtiZjcFOw
	wubikVEp3ZK5fUGgkFJZvUkxIDlNY8BsunZmY2TTRlEuDxmFxbN6HOH7Sqbq4CQ1
	ns3Q394W7OQxZkqvkX2XgTHLqCCeaxxAUSZ3iqG/J7CWqdyxymoo8r/YYHhmsNqX
	AmfU9TgpCgAxM6bl5KV5HrbocpqyfrEeBqEFI8OExlUIHBfXkTaxAQ07QpcedmfM
	EPNrY6RWSHpTZKGyqRZejWf32p8Bor09t/MVEaF3embzTGEMnbxIQLx3MnOUmdYZ
	TOi+k1dPv6iGMRNc/bsGzQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796271625; x=
	1796358025; bh=iQOzfUxo2DWMoOtLvxBZE8UrLAjw7onkZwnvVSopvqw=; b=Q
	gP0y99XcY0uE51r0NHq6velDmNulSvtTku/iWCIrwSLZ3My83tWS2W4VRW/X2bkK
	a+9nGWqjGn+vDNDR91tjVXsNwV/I/wgRSIQnfkA88QGOFMuai3jlVGGq5CKGjfWe
	nAz/a4vZIXrJRGrkDcqxK+dryHW7v93AXJraOg6hBFIlG0LND/6gHLDVFKN1WLN4
	H58UtreMXp7TBFdCKqcrmsgLjL+CDqa7zlnZLHem/DP4vKr1cazDq5Bdtc2w/raZ
	BA9Jg1rHk23FXfKYXqDtjWHYht/8MfRP/0VC9BPp6WJuUHEEPawHT7sexbwS7R0J
	2KE4Q3U7P4WE+gE3RJ6Xw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796271625; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PGxpbnV4cHBjLWRldkBsaXN0cy5vemxhYnMub3JnPg==;
	s=fm2:rsa-sha256:jegoXyPKtOIsn24PQmHDZjCigURJG9Bmhlqs+G3Wo4V8uBJ
	Y+6rs1BgztvaI8QriGzfDnz9tL9xyM1fp4AUWSwpOhgKVpjot6e5cT43Wey3sGxM
	neaV9VAB0luS3VyMkmDSqw6Izr4yJQCfxceoMu9FScZ+rpjE/T0yLBuJVCVABDFG
	Dau7IQLwOo9t3g0iRuRdTuXza5aIoNbkp8kCLPLcsA7QQGbRbOw+kybW68zOVxhv
	yh2mFesrzIspGLjiAYe288VJsD0qPM3MXcLW4TRT3spz7RhRpdqFtkQ33jmCS2z6
	jcfEJMVZ+jt968S34fCOU7jblwv3RSh3Jy6qBrw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:TGg2VQv3UD233tDSI6a2+ij48r+UhMlXHiDu8LYknmc=:eb+YEnlDGv4U6j99P05HhAgdTOmgUKDTVyjt45wYTw8=;
X-ME-Sender: <xms:CO4Qa8fRlh2lE3RHlm9QJPwAQdwLp62OJsG3-smnVVpVUwIKHqGrPA>
    <xme:CO4Qa7ph_mFhyYnfrQvsmAMwAokBGcdG7ETv2o-ru62_XWrHQJICQ7KbVGhyo5CWC
    jgEUblYdhg9tta4L37Q6tA2s2YpCmrlUikGem8wTPWYP2N_ldGlIjXe>
X-ME-Received: <xmr:CO4Qa9dz5cbsYcMx27Lhdtbrm_uFCyoXN-FsGWSeIyN8HDs57JINSX4TvCkZq8-Y9Qzrt2x5EbyZwbCFGgDj32xL>
X-ME-Proxy-Cause: dmFkZTEb/FKcBhNqa7TtoWHXeXenzF9A9j0z9SXtjgGnimwGRWMon61KK4Jgppm7Zg8HNr
    VB9AeEqeRMOT18rbVGNeoSyCN240eFXh4IIyZjDcOijdiKxKCjDSDOGTRnUIvP+OvFtoMP
    Cgk3JBsTS4jzw/cu9BzM4wJAXIuD8lYMzUSYyAPM/9/q/rr/AfuqjHQ2uhYwsbNcLL0yDi
    Z4Z63uziClhwws9xRhe2DGtiwc1F42GwXIVfQOX52MEcSAoGfQGdZOqqjT6WKHyj07C+/R
    lfaU6YFI4CKmsCIqZDEzCl/x7DSiTFiExRJIQNz/NG2zQnprfEBWkX1zrIDCt+BWFPshfN
    9XMlo4ceopwcPYlFIymgIPoH4bS/+Jlj5Ga8MAvKZPD9iEnS6fE3tD9C1ECDKKlY5lqKGh
    ktl/HeNWLHwzf5lPUfA9OgNstekcWtD92bbg4uvq9RQ3DWZX+I0/HYMthHMI7xShITXFyi
    h+DKxkFA4NJ7sOIt2viSI+G6HPh+My8HH/2KkA4tNhhHzEARFypFgn27u9vuCvGYPviYT5
    bp4dyf7eLqIEJ02XeOoanUN0od3S+umwsAd/qPZl66JZpXtbAZZMggBskVVGhxBIuwd+qy
    ZCsYwk/CSxi9dWv6n25Z++modyg4VfafnGW1Cs4yd9wvicl8Yk9bc8eg+KHA
X-ME-Proxy: <xmx:CO4QazkVPny77sfkhWmiMTJEO-1b65n-tnXTxy7PgFJmLZG5qm-N7g>
    <xmx:CO4Qa4uX0Nbri7qfGjQfwyGpbKBIASGqMczIo_RTIk7XGi4njmPo6Q>
    <xmx:CO4Qa-yZeQ7QCoLuXWBDI4Ux-PT8qxVJUvDpDHX6wUSuQszSABHc8Q>
    <xmx:CO4Qa7z6cUHia2KetlmUUhEcB5_FWETmCHAehXiCOqNjY6gPXljV5w>
    <xmx:Ce4Qazk0dLat3_uBEr9hOwIw0x5I1yCPPX2_8qJR9I1XHSnZmB0M_uff>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 23:20:18 -0500 (EST)
Date: Thu, 03 Dec 2026 13:20:14 +0900 (JST)
Message-Id: <20261203.132014.1268595266056350975.tomo@flapping.org>
To: mkchauras@gmail.com
Cc: tomo@flapping.org, ojeda@kernel.org, a.hindborg@kernel.org,
 acourbot@nvidia.com, aliceryhl@google.com, bjorn3_gh@protonmail.com,
 boqun@kernel.org, chleroy@kernel.org, dakr@kernel.org,
 daniel.almeida@collabora.com, gary@garyguo.net, linkmauve@linkmauve.fr,
 linuxppc-dev@lists.ozlabs.org, lossin@kernel.org, maddy@linux.ibm.com,
 mpe@ellerman.id.au, npiggin@gmail.com, ritesh.list@gmail.com,
 sshegde@linux.ibm.com, tamird@kernel.org, tmgross@umich.edu,
 work@onurozkan.dev, rust-for-linux@vger.kernel.org,
 fujita.tomonori@gmail.com, stable@vger.kernel.org
Subject: Re: [PATCH v1] rust: bug: use the WARN_ON() helper on powerpc
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <axDlwxgajnVZkk3X@li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com>
References: <20261202044915.1463133-1-tomo@flapping.org>
	<axDlwxgajnVZkk3X@li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com>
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
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 09:18:05 +0530
Mukesh Kumar Chaurasiya <mkchauras@gmail.com> wrote:

> On Wed, Dec 02, 2026 at 01:49:15PM +0900, FUJITA Tomonori wrote:
>> From: FUJITA Tomonori <fujita.tomonori@gmail.com>

[...]

>> A patch that adds ARCH_WARN_ASM for powerpc was posted [1], but
>> it has not been merged yet. This patch makes the build work until then.
>> 
>> [1] https://lore.kernel.org/all/20260922054311.906816-1-mkchauras@gmail.com/
>> 
> This has been picked up for next release. 

Great, then I'll drop this patch.

I couldn't find it in linux-next, so I thought it would not be merged
in the next merge window either.

