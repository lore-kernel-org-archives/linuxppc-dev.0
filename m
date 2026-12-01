Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCD2E606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 07:47:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YA5q4L/t;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=h27gle4X;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ILZfJkZu;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Hamhl3VP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdtJt0XW1z3bld;
	Tue, 01 Dec 2026 18:47:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a07:de40:b251:101:10:150:64:1"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796111245;
	cv=none; b=K/eAnAgi9z+i+1WFIug/OB/K6tE7560K8Rl/X172mhYar53R06GhCqytkLqEXj1wlHWeWyfJSuuXdhOMvHGxRaguhzpSzFD3ofauSil85OWB+2Xa23EtM5klShkJJN1NWjQquaYYotd6U/XVXAI8FTCTMXstKZooBFRmvOuWiI/xViPMnz5CN2zov/aAt4v8FpjRM65ypAeypHLPB/WykvjhWPXiZaL3T1zQn3PB1bpLXcHZYF9qhBdQmzjxJFVZgnP+s0ZgNJM7nLV/jg4iSAuyGts5MKAMN0NEykJN/tvMkM5L9nDoZlFruPH+6xoXEEy255sNLRPPeJGsGhvxUA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796111245; c=relaxed/relaxed;
	bh=Nx5m4Oj7ovpREbA7rRtUMVdMQJcGyqi2umffUGmv1FU=;
	h=Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type; b=lBbEQVF4wlSdTebYqkx2Tfud0eusp/MY4Ssy4xGBG4uZS6CiU8iB/516JJLj9oRgZfr3JquIsmx+o1zPmoUWazUTCt2ypJf9IK6iBV/9/QavnA5ZxzLAbcslmEL1JjlYRo2ijbjPZKj8N94BFiTrHsUEYQLG3bEV0hn5+WGrZ0R3D5Ax2zcAILOY08QX8W6BOaOTfYm/8vh+l7igTgGU21RuaXLHsifLNm1+PLQrwDGx0YyTlmkOHeJoV6NjHjrF6Kfg4x7WAUFouMat/wCKTjxlhV15AxVZlRJ0GmDKpdcvdztTDwkiAzxWXTMkREUKaO4ek7SbX5dhlczlHYBZJg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=suse.de; dkim=pass (1024-bit key; unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YA5q4L/t; dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=h27gle4X; dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ILZfJkZu; dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Hamhl3VP; dkim-atps=neutral; spf=pass (client-ip=2a07:de40:b251:101:10:150:64:1; helo=smtp-out1.suse.de; envelope-from=tiwai@suse.de; receiver=lists.ozlabs.org) smtp.mailfrom=suse.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YA5q4L/t;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=h27gle4X;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ILZfJkZu;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Hamhl3VP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=suse.de (client-ip=2a07:de40:b251:101:10:150:64:1; helo=smtp-out1.suse.de; envelope-from=tiwai@suse.de; receiver=lists.ozlabs.org)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [IPv6:2a07:de40:b251:101:10:150:64:1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdtJq6LKqz3blR
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 18:47:23 +1100 (AEDT)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 80A2F22399;
	Tue,  1 Dec 2026 07:47:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796111238; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Nx5m4Oj7ovpREbA7rRtUMVdMQJcGyqi2umffUGmv1FU=;
	b=YA5q4L/tPUodg9M1qd3ud00COxQ8XYHbSrJFReWpFFF0L15IHskXJrcVb6NH0iJaYH1qki
	joNDFVcOU7uZ5k75LCwZuiwAhtKAzYnqSEqIFa8YmpcAHF8y8/ZV3ffiWM4pyoyRLTsXn3
	Quop1oEzLjAVAcztEDm4o8nWvpYZf8Y=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796111238;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Nx5m4Oj7ovpREbA7rRtUMVdMQJcGyqi2umffUGmv1FU=;
	b=h27gle4XMNWGsfSCIq3e7PmPntojyEqmwSz+WeX786kv4SpdmwfR47Rm8HubNFzXnz3Oq8
	4xkn6y935mTmhNDA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796111237; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Nx5m4Oj7ovpREbA7rRtUMVdMQJcGyqi2umffUGmv1FU=;
	b=ILZfJkZuFyoHQxmgSp7mlJ8eZ8td5g1EiXRYGj8RDT3UXpyaKlANbRtaSqVWelNZnFOmmb
	cwjq98y9CK1mBdQ0DdDc+v2oonGeOPnTo3eBdivPuNDMz4Xo/uVe/T6O0AKcF1yZl9UXBN
	CN0qdMtlz7ZCIeUBW8ubjVGaxd/Bg/8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796111237;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Nx5m4Oj7ovpREbA7rRtUMVdMQJcGyqi2umffUGmv1FU=;
	b=Hamhl3VPdhlDDbCCAd9HhrcgsQ6LNrrBIXTUDQK/4HcVUI001o1wrbmTm5oACBoJaGoflX
	nZaKR05LGB6RGBAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0ED11133F6;
	Tue,  1 Dec 2026 07:47:17 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id q4GQNIR7Dmt6KAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 01 Dec 2026 07:47:17 +0000
Date: Tue, 01 Dec 2026 08:47:16 +0100
Message-ID: <87h5gx1lyz.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Cc: tiwai@suse.de,
	perex@perex.cz,
	johannes@sipsolutions.net,
	linuxppc-dev@lists.ozlabs.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ALSA: aoa: Return ENODEV when no sound card is available
In-Reply-To: <20261130123445.3060-1-sreekuttan2156239@gmail.com>
References: <20261130123445.3060-1-sreekuttan2156239@gmail.com>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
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
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Spamd-Result: default: False [-16.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	REPLY(-4.00)[];
	BAYES_HAM(-3.00)[99.99%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	FREEMAIL_TO(0.00)[gmail.com];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -16.30
X-Spam-Level: 
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 13:34:45 +0100,
Sreeraj S Kurup wrote:
> 
> aoa_snd_device_new() returns -ENOMEM when aoa_get_card()
> returns NULL.
> 
> This is misleading because the failure indicates that no ALSA
> card is available, not that memory allocation failed.
> 
> Return -ENODEV instead to report the missing device correctly.
> 
> Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

Applied to for-next branch.  Thanks.


Takashi

