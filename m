Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B635606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 05:17:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UhKIC345
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkkcQ1vypz2y7W;
	Wed, 09 Dec 2026 16:17:42 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796793462;
	cv=none; b=Kuwr5BOvralBY+6eLSlPf/40QzGlIE/9unp2HuDrUD/CydOtviNzqZEyYW5Hktuk/eJuNJuJhqQ0RYpG6hq/bjaNaDi7y1vCsMSnUvrZszDlrsCq9Wqr0LIYPVvXFMCwoVi6Hlv1uNsTDfNp8tyaw0AbyPbtzJTlV5cYr6BqphQKrzSb79/qCZc26S4jvN13ToSzss7gF1wtpSial6G+bkRIkYMDG48KDkOKAVB2QTRSbWoLdyQBkxjtDZJX6PhWWWh8ngtsHHrNXe6t9fpTPKqiVHPdfb9A4InhN4YdZ2UYkzQzuhNLfVzLT9MBfyEAHpTtV8x8horb3Jpew1eKHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796793462; c=relaxed/relaxed;
	bh=3Q4mR0pPjO0qYqhQ5A9pvPi4j31VQD6xFARqXoCObqg=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=KR1IZlXq36+H3iztMxmJ1gYRP6cUEHtYvnVOGEXFFNhcdvh0fkLdoEC8HUrSdpD/B/c2wveKz27aMmYp+LDgHPOqACYiIyJL4a1/jz0gX0UtQEN3+z+nQL1pwXCjNDmZkF+B1egLKBriNX7YrNqhuJfgX1PnVMQE44klCKAIBThcw8JmKuCeoLnyDgXHynabGHOFteJIc3knJvUqOXrhsCUjsTWprPY1x+MdrZ+0V42orJa2jtGrL6yyLLZ4Ql6xL4kKYRqeBaKJ5bjo7WhmWB+F5wL9GfL3NDTi1FNN+ky3TyhHLXcy2LAKCevwcj2Avm7bchmL1236nZnbHD8Ggw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UhKIC345; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::132a; helo=mail-dy1-x132a.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UhKIC345;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::132a; helo=mail-dy1-x132a.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132a.google.com (mail-dy1-x132a.google.com [IPv6:2607:f8b0:4864:20::132a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkkcP3kdWz2xyj
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 16:17:41 +1100 (AEDT)
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-389b2887035so608282eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 21:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796793459; x=1797398259; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3Q4mR0pPjO0qYqhQ5A9pvPi4j31VQD6xFARqXoCObqg=;
        b=UhKIC345rZK3TbUz5pSuLGOWZlJlQ9ZOedKUiSSuauWayBapQ5oveoHb4sbkw8SLNj
         HdNga5B2kJDAypt5OpFXHoCpDZ2GGxM+jAdOF4z6uh4RdI0If8wQ+OGkrDswKxecjquw
         88tQIeAW65ofNbnMtTVis6kRRg4nxQmv9TTnXlWKhiLkorV5BWHDOMmOb4MvH+RtIfH1
         n9zgYHgD8n2N9WHWgF4zZRZDALyvh5EdmglsA4xdCAmE019aWqkWh2aFq6LISAQzSraz
         ZbnZ941JCdBQ+I4vGbJ71UmNRBIoawAOcC84CZ6SMQrkXRjeMz6Pj5FEqQHJEQ420mYX
         6EHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796793459; x=1797398259;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Q4mR0pPjO0qYqhQ5A9pvPi4j31VQD6xFARqXoCObqg=;
        b=2Fb6kQmDzDswDIrKMeen6MbwkKuRQ/QVlF2vnWKmquhGufVDe/w+87PVr/ucegFrvK
         GsTV90C55VCTWk5en8SXoDTsisLpsNWM3oLrSgRMowalc5tYFijsCHiRBf1szdT9+Jth
         7lLT+XmpBmtTpZjd2Wzv7bVAp+NX00GC0sHcJgqUdiWlMcL4STu+TM/chnSgNEge8cwc
         SkJoA4HTDOpzo1hBPxiD+/TDnn35av7O9zIPRNaekvJO+Cl3mxxez6vZ4j6fEr9VlhlP
         txy9hYYdnyPSQaH354KlYKja0MRnm7LwyFVAeAfAhbtKmao96ct09o2vJMFKXwjH9vP2
         1nFw==
X-Gm-Message-State: APuU4Z8DqLPhpeTvaRsnEsnMZ3YUz+90BJFSVkJpNItxvANqxrFrmtLV
	rSDbh+juEy/76ukHV5VrbCF6jZBUReU2k76SGan1MeQ7n3OrqoR8hP6i
X-Gm-Gg: AZFdTZcwVjooI3Lbxubb5UfLDPdf/LzysechZeRvcz3bcCYgmpc7R7SXbK+reFSfBnd
	3tlQg0x1/HlVKBZFsftAhTHdmY8zoL12uSuylAnYyUpH074vT6AjZTsi5i1Or3ZDwhjm2VBo/Et
	ItOQC2jf0tpjLPPyBE8v9M+hIdL9s5Q+19ZYcefEy2ZbWpUVckPiQtqTFQrfZEwykSA5gvxSrcw
	5cZ9ja1WrxRNf7aSSgkcbELgnUns3ll3yd9eZdrquxgJorIqjF8iUCmpiOVgXzCWbgaChWjuSwG
	zYNkfe4XN7ZgW6u8KqKjypCN5DSHZp1opBjyoWNm2TB0hd32d0244M1pQsiEVNyZgvxMusM2Y3X
	jOqj0fFXNBvWmXlv7AUFxyr4CyssRZutUcKuAaZQrsHE3HW/2wF8VYKy8Vv9IC0rat3sy5BsgeD
	siHxkYVcaMKR6DrGPsCxJ33lGwTRQarPmWklFKaKc/lSG1pS+eAoyYcgsyx6mlAOE1WaKQckumu
	0z36ZCozc+ZhHFsLarDZZ78EfDOXAFbDNqBDo1UOtwFtxwwfAEcsAAbCliGPVHYicEJRI4NnD9W
	kO3XfpT8jpinTqyCvST0tNkiWrga
X-Received: by 2002:a05:7301:f09:b0:387:2d4d:596e with SMTP id 5a478bee46e88-389bc5ec45bmr1513003eec.38.1796793459051;
        Tue, 08 Dec 2026 21:17:39 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc33a0sm3539949eec.23.2026.12.08.21.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:17:38 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Thorsten Blum <blum@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, Christophe Leroy <chleroy@kernel.org>, Shrikanth Hegde <sshegde@linux.ibm.com>, Benjamin Herrenschmidt <benh@kernel.crashing.org>, Jean Delvare <khali@linux-fr.org>
Cc: linuxppc-dev@lists.ozlabs.org, Thorsten Blum <blum@kernel.org>
Subject: Re: [PATCH 0/3] macintosh/windfarm: Return -ENOMEM on allocation failure
In-Reply-To: <20261129125037.1173191-5-blum@kernel.org>
Date: Wed, 09 Dec 2026 10:44:58 +0530
Message-ID: <fqw7ujal.ritesh.list@gmail.com>
References: <20261129125037.1173191-5-blum@kernel.org>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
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

Thorsten Blum <blum@kernel.org> writes:

> Several windfarm drivers return -ENODEV when kzalloc_obj() fails in
> probe. Return -ENOMEM to correctly report the allocation failures.
>
> Thorsten Blum (3):
>   macintosh/windfarm: Return -ENOMEM on AD7417 allocation failure
>   macintosh/windfarm: Return -ENOMEM on LM87 allocation failure
>   macintosh/windfarm: Return -ENOMEM on LM75 allocation failure
>
>  drivers/macintosh/windfarm_ad7417_sensor.c | 2 +-
>  drivers/macintosh/windfarm_lm75_sensor.c   | 2 +-
>  drivers/macintosh/windfarm_lm87_sensor.c   | 2 +-
>  3 files changed, 3 insertions(+), 3 deletions(-)

All 3 changes in the series looks good to me.
Feel free to add:

Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>


