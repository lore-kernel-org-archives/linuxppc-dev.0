Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 973C8606E443
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 12:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yJN93IE/
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjgdl0bpdz2yDm;
	Mon, 07 Dec 2026 23:00:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1335"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796644810;
	cv=none; b=MoVLOLRMstp6ndpfHKu4GR23pQUyGHHKD56Hb+LZcYEd3RvT/6Q0ut5HxqUHXRcvbyyKP8TlqbVdRVCl7P+GseS+149zZBxTKqDkLbKvyOQp7f4+aEX951IIg/jfxEA2NNC1Zl91MyQyAg730NP3tcGtDnU8iSLGFdK41mE4a/OF2FoqcTNirPPQsVZ7HkTvWd3kcOLxBjW21k8ciUYwlp9mMubLndjTxy+WpihdrP4vWkh/QgZiFcTZLTUntN84h5PhGL5RwnQdvNSTFGcVd0tjxuDnqXyc3N6NaPNhvxdquV+DiyqOK5hCwaO4xJGeYS8P1rNROpwvYGaj5axElg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796644810; c=relaxed/relaxed;
	bh=eTwbwHyrzhJrYw3Wq79pvaslSDgAUw7R5cJ++2YMZA4=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=hd8h7H9Gvi0D39Re726y/0nRwBQ73lP/buKWvkz67M1dijY2FShFMYk5rnKvt2eFm7IhVejMDdETFu5C3XJerIB1zwCY3aZIp2jfAf5LfbPffumNWUqakd002odC/yIplnS6nFKnTmkO/X5Taq0CNAZm8ChNAmSQAkZ4EXtoG1YoWq0AS/AnycW9iezodanSVrHmQSUY1e/iHpgM2BvSN58lSqm82WeegchZy0ohXsF4VOJUJXhadvZF8zue8y6qzl2XlWqI6IxGkAEhKMyuG+zbIpVj/YACG7fOvEh/EM78z8bSmPLP0EAQUPe0qcFzM19t7BnJDWJFjYb5dg2g2g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yJN93IE/; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1335; helo=mail-dy1-x1335.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yJN93IE/;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1335; helo=mail-dy1-x1335.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1335.google.com (mail-dy1-x1335.google.com [IPv6:2607:f8b0:4864:20::1335])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjgdj2g6Qz2yDc
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 23:00:08 +1100 (AEDT)
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-3874cf7625cso4045522eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 04:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644806; x=1797249606; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eTwbwHyrzhJrYw3Wq79pvaslSDgAUw7R5cJ++2YMZA4=;
        b=yJN93IE/15LV+8EjUKcYq6JSACl+BfVi4vGevJeAWBU/0Mh7HazhE8QE6uT3xlr7ub
         x1JQirpM5wOSqcdqw527INpbLstUr6iADglIRvWr4hJbX+ihIvqt+RCE/Ui3ssuiZfB/
         oF6so6pzTHRvWEZlaJ5jZLyq1sx9q+aqU7MdmomDY55poYu6U154zP701n9l1unQ+SUC
         88j0cvm0/AXIS+ljpvvMJt1fDU0PWIY22x1+1sHMPvrvQClBMUcmWzRgnMHzFv1CJKFW
         HZelVuGdoSOZtsGFPrUXrim4jIwfIJkHkgOdeOmg1jaLX77EEYmXeOvePy8zsrcWmV/D
         osdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644806; x=1797249606;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eTwbwHyrzhJrYw3Wq79pvaslSDgAUw7R5cJ++2YMZA4=;
        b=GF5IkgtABsoQwdUhWKyp0HktEF0Y9akt5I++h0ImS5ufy7pzAHswQGhtdNeOsZ+J22
         +2lbikCRzK495Jnr34zUGhGmoj2lH8zpvzBzq7UKYxdtBD/iX2LLLa5UZZZ9pFK7tT2u
         mLiUSElr1bAE0pL/A3sPQ8sfRRRQ42wLRImoIY7+ADpACcHCZKig29CUVlGd79ur/D0i
         Do4RvVTlL0mD7di2YhyDAxyaWxi9jd+c/Cbi/zLCEbwqzzrVhjy6v79ZDbKrxleiye90
         DjQ+otgTsHb+BD1/Vsa3JA0gGClh/t4i0c5Tjr+hj523wMUkR/b2PODEwqaSMNqDdHnG
         gBaQ==
X-Forwarded-Encrypted: i=1; AL+hErFptMA65SYgyWPYaxqsxqqfOgDdjOqVth9WebMYYsAaXzLswK1m9jlUmergrUL+sz6O1ZLRrfQKbJGS52c=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGTjrO5O/QkuQhwNK1kWbzLge/++tBxcPFK+NFvfd/AXlricsMS
	uEYM0DPqE0K3bpWTkhwjgBn6rTFXHM70ZovV+pCRqKJA8M5QJ/bPdik6
X-Gm-Gg: AZFdTZcsW8NAcT6rXmHdVcQmWy85ceJVaNNECZtmc9pY4LUp7uIFeZdT3U/wZEBxSVc
	scKKgpdB8kiqV5WIR2igMXpMCkJnC47uNygOkpX3fXLAXaa4nKffQ+6CPK4NjpsiCCZMAVN29/C
	zMsSG0HqG5ikGkS7+mRdAzoWrTg9zBVK+g3R1hJiZg0iXXnc7dNLczack8UZAJtkoTouFt3UoAm
	+XFlHLZRxEuzd27C01+0irejy+qDK29NGtgXWb92KGw1ZcuWimiq8yVNsesIPoWhVOBN1eEu6bY
	R9D67Uqdd54XEOv/BNFxq31Rnd4bI7aSJcToAIk0yDby9cQcY6XhlbzRIVohH5VpKAXEh+aVD52
	jpj21/QON32/i1ctyDU1yWAd0ly6jKkTRAeNyVCdm1aw2D2L2MbsSZb09Loq+E1GTE04ZFRQuZ/
	nZnjgQFm79U9qzLNWcq6cMqzVnOnPABb3qcTN5rXsjT70cXVpcvFot1NeGcwkfEoMNOLsxsRELf
	Hvc+jTf3hhNW/DVOhXQ5EqJjFF+6h3wnu0Ef5P+P7mv6vwl4nBQ3plROzcrPOdG5s9u1p4qIKWh
	elYjRU5sYNPFpwR+e47ZyLjJszU=
X-Received: by 2002:a05:7301:f23:b0:386:d310:4c1c with SMTP id 5a478bee46e88-3875216e25dmr11043142eec.21.1796644805610;
        Mon, 07 Dec 2026 04:00:05 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm42444345eec.26.2026.12.07.04.00.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:00:04 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Manuel Ebner <manuelebnerli@mailbox.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Manuel Ebner <manuelebnerli@mailbox.org>, linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc: fix kernel-doc warning
In-Reply-To: <20261122182346.1479340-2-manuelebnerli@mailbox.org>
Date: Mon, 07 Dec 2026 17:29:05 +0530
Message-ID: <1p7twbcm.ritesh.list@gmail.com>
References: <20261122182346.1479340-2-manuelebnerli@mailbox.org>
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

Manuel Ebner <manuelebnerli@mailbox.org> writes:

> Add 'struct' to kernel-doc to fix:
>   $ ./scripts/kernel-doc --none arch/powerpc/include/asm/hvcserver.h
>   Warning: arch/powerpc/include/asm/hvcserver.h:30 cannot understand function prototype: 'struct hvcs_partner_info'
>
> Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
> ---
>  arch/powerpc/include/asm/hvcserver.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

LGTM.
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>


