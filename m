Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BDB2606A325
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 07:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MRL7BMQM;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UxbBD+9n;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MRL7BMQM;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UxbBD+9n
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdtW444MCz3cGb;
	Tue, 01 Dec 2026 18:56:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a07:de40:b251:101:10:150:64:1"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796111776;
	cv=none; b=P+uesuG0gJTW/mhhQfHJar8RyemtVGT56t87UpH2JxSNJod+6dxl8d45aN3gXW1mlbicQXF+ZlWX69N9iVktAEdQ0Moa9PdIibaJrMtc1P5IMcl/7KZxUzu321w1wSm1MNcuM6IsRM799BEzxBy0Aj8K6zfhk2iOKnvXlm3YIjLz4xJnRW+1ttecYWTkKteSZag3JALjYO0FOxqXlfoFacAoeszJHKApjyS+b4cJS1mcE8VFc5zLoAsGtidCY/wnooIqcNJZqga6AAHKkRpwtNdUKPBymuXawwGzqbgCCdzmElUG23Bcc2IVjPU5D5NuIF81ans6v+MXfP73GBXHEA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796111776; c=relaxed/relaxed;
	bh=zLE/5wjOCuUcHrc6UsuCUBeuNna1B/GRGFKoHGzz620=;
	h=Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type; b=RrnRIBAg681z+uR+5kp+xcX0tiKBGAQ65SutlZEd07W0iQfzbjWRyG7c+st371TuIZP6PHqnpyexareNl9864J3d4V/s4lp24cOm12g2c8A0XjZqPabjXdvn4uM4z+Sc7PATCsXw/8pBR5tv3VHSGG97k55m0G5kOhPEp0eB05X6uk9fpcE0yGfp0ZHhJlvkDqMsxKbV+B4iRTM6VLTfr68m7v15bfT+mG55ewmeERMWbbZPfvPMFUqN3IdRDQ6TiyxWxdAtsmqJGLypzIH8eFVPb5OdgMXrA4GC8S+VoDhuYWfbJ1Or9lE2aiNjhgS8w38YNddSR1u76tQZdkP6GA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=suse.de; dkim=pass (1024-bit key; unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MRL7BMQM; dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UxbBD+9n; dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MRL7BMQM; dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UxbBD+9n; dkim-atps=neutral; spf=pass (client-ip=2a07:de40:b251:101:10:150:64:1; helo=smtp-out1.suse.de; envelope-from=tiwai@suse.de; receiver=lists.ozlabs.org) smtp.mailfrom=suse.de
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MRL7BMQM;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UxbBD+9n;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MRL7BMQM;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UxbBD+9n;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=suse.de (client-ip=2a07:de40:b251:101:10:150:64:1; helo=smtp-out1.suse.de; envelope-from=tiwai@suse.de; receiver=lists.ozlabs.org)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [IPv6:2a07:de40:b251:101:10:150:64:1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdtW35dpnz3cFq
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 18:56:15 +1100 (AEDT)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 7FDBE2239F;
	Tue,  1 Dec 2026 07:56:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796111772; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zLE/5wjOCuUcHrc6UsuCUBeuNna1B/GRGFKoHGzz620=;
	b=MRL7BMQM2LPSBjyYbxzwwW+QHjxCclSwtnLpMNGtYAQwwJNEb4iLqlE+eKc9dtFeMyCGWA
	tV2FDJ9kGfEOb9fylkwJ7A57vLLaeuzk7rc4I/L9JNEmVi4bYSEumq6b1H9xebsaI0wCfx
	rE5yl7hGxRPNtnftFUuo40Qr0ToHrYc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796111772;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zLE/5wjOCuUcHrc6UsuCUBeuNna1B/GRGFKoHGzz620=;
	b=UxbBD+9njPwZ7DTkZS3Y9eWDlVIc7lZsg3eRWffMq6ny2goU2qUTX4f+cJ5s3Lifr0rRp9
	ho34f9ULNTEfd2CA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796111772; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zLE/5wjOCuUcHrc6UsuCUBeuNna1B/GRGFKoHGzz620=;
	b=MRL7BMQM2LPSBjyYbxzwwW+QHjxCclSwtnLpMNGtYAQwwJNEb4iLqlE+eKc9dtFeMyCGWA
	tV2FDJ9kGfEOb9fylkwJ7A57vLLaeuzk7rc4I/L9JNEmVi4bYSEumq6b1H9xebsaI0wCfx
	rE5yl7hGxRPNtnftFUuo40Qr0ToHrYc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796111772;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zLE/5wjOCuUcHrc6UsuCUBeuNna1B/GRGFKoHGzz620=;
	b=UxbBD+9njPwZ7DTkZS3Y9eWDlVIc7lZsg3eRWffMq6ny2goU2qUTX4f+cJ5s3Lifr0rRp9
	ho34f9ULNTEfd2CA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2A138134E9;
	Tue,  1 Dec 2026 07:56:12 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id B7PGAJx9DmtWMQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 01 Dec 2026 07:56:12 +0000
Date: Tue, 01 Dec 2026 08:56:11 +0100
Message-ID: <8733sh1lk4.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Cc: johannes@sipsolutions.net,
	perex@perex.cz,
	tiwai@suse.de,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH v2] ALSA: aoa: Fix codec unregister handling
In-Reply-To: <20261128085235.2984-1-sreekuttan2156239@gmail.com>
References: <20261128081025.2878-1-sreekuttan2156239@gmail.com>
	<20261128085235.2984-1-sreekuttan2156239@gmail.com>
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
X-Spam-Level: 
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	FREEMAIL_TO(0.00)[gmail.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_SEVEN(0.00)[7];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 09:52:35 +0100,
Sreeraj S Kurup wrote:
> 
> Fix aoa_codec_unregister() to use the codec's own fabric pointer
> when removing a codec.
> 
> Previously, the function checked the global fabric pointer instead
> of codec->fabric. This could call the fabric's remove_codec()
> callback for a codec that was never attached to the fabric.
> 
> The function also called module_put() unconditionally, even when
> attach_codec_to_fabric() had not acquired a module reference.
> This could cause an incorrect module reference count.
> 
> Use aoa_fabric_unlink_codec() to detach an attached codec. This
> helper calls exit(), remove_codec(), and module_put() and clears
> codec->fabric. These operations are now performed only when the
> codec is actually attached to a fabric.
> 
> This also prevents releasing the module reference a second time
> when codec initialization fails and the attach path has already
> cleaned up.
> 
> Fixes: f3d9478b2ce4 ("[ALSA] snd-aoa: add snd-aoa")
> Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

Applied to for-next branch.  Thanks.


Takashi

