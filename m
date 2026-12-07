Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF1FC606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 12:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8Uo1SVV
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjhxS52Mmz2xNC;
	Mon, 07 Dec 2026 23:58:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1329"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796648332;
	cv=none; b=maZLEp/eVgofzAAxaZLz6b62SVv3p6iSftjDnNix03H/ma10LPL5HUhaflL6GcEbM6RyfWSvgowPq0+7vtcCwsaH3lneHqxLznUpc7Tgq/J57utxkloP4xWt7v4aG8jG1+Df37hac7tT2X/QFfQZhzwF3gAxBi5SE8Km5GAJnVUvT+8NGN2oOJPoh8JDevutpa12pdkwUkHuMrvoZSp2/IfiJnN86r8aQQB1pgAE2KAFt63Mm4PmvYUxhY37K0xLyqLv4V2hhAQYxr/CwYDspGQPzk1Gkeu5EZhYzED6eAMBr+z42DGaF+9IECXFA+RuxKr44MDfuvbnpRjlxUjbug==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796648332; c=relaxed/relaxed;
	bh=tzR7g127gPMUp7rQdc8jQ9VQ+Lv2rVuJ7Ok5SypgE98=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=g7BqYv+qEgxCnuLZyyaZ+9UdhaZVBBH+llhIrdnubRaOv+pqLpRqg+pQe6gCA6JkYJ095SePVUsUQta0TIc+bI8plA2hDM42+m6ObMLcZ6h1efZKZQNhBiraFACNfUiHvF4P/Nlzp4sQ+KrTUfVqIy1/6VnuiRJrNmBa/CbNx3BlKxEV8f+A0RfM5QsoKusDoUv7yY62pupXb8pyRyccSaw6wURkzeGy9EBUzhUlhXt6wKi76Xi8q8otJOBH6kkHmuj4rcw0/wKDLyzsSU5VLCUy6uXaOk1HWgIlRZWIv5xKBuCoAoWte5suU8C1IT9tnTX3d0q6whMxvs5mSqZCig==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8Uo1SVV; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1329; helo=mail-dy1-x1329.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8Uo1SVV;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1329; helo=mail-dy1-x1329.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1329.google.com (mail-dy1-x1329.google.com [IPv6:2607:f8b0:4864:20::1329])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjhxR4w4Vz2xLh
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 23:58:51 +1100 (AEDT)
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-385d8a00598so4624801eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 04:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796648329; x=1797253129; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tzR7g127gPMUp7rQdc8jQ9VQ+Lv2rVuJ7Ok5SypgE98=;
        b=W8Uo1SVVQzO6wH/CW3ic/BdBCfUGzPCb38SkBgbmNE8nGgrTlGKP+JE7o6Uu1tfoyo
         CZkuXZRfF9cf/x7o2X/k4m85vxH6oQBwqYyKNiHiBAT8X7zW2xjx24XZpVAJxD49ZE81
         I5d4NoO+csJPM5EjadGg4hOt8zLngUzTaRt74ATddaoI3QMXcZhpdH6nzZbpwMJq9p1a
         XJwcp5+a8ACOJ9wItAt3e7Mahv4kUs9ZEIrlgFvNPCuiju+Jk9oYaJA4HU66fGJ0NuU5
         9sKx6E47pO2I2yXIqyW2fLjs7LBaazL00kLsvfqY9tMn9x0iwO/Zqc0AgEOl1lhDZ9/r
         W2YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648329; x=1797253129;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tzR7g127gPMUp7rQdc8jQ9VQ+Lv2rVuJ7Ok5SypgE98=;
        b=A7CH9Bp+CccPKuIvHjAoRdmJfNYVpahq/gfcQY8dkeiLkhHmvxZK/hv35T3fXGlU0Q
         dE7FFTOo450YbJRSDeTJkFMU24MOYAKQN7QIdEf7+/rTT9b/BBc2ykUtt+gUjDfWSNat
         jdwmQe3jZQJD6ffkjETE+1CxHGoBETW+6cQHN6Dq84ICgn625qRFPLa5G9l+bod0WIXU
         Ke/YIfiHe59W5Te6KVKhAxxzjRYD14yQfrRXzZn5TeXLkoX70ggZsNzCiILzvadOgKhV
         8xI8v9wb+vWO+RwLYiDoVO4G9FslXvy8cYfKycw+SMt/zhHWlsNUK5EkT1pYgFc1QM/t
         GqNw==
X-Forwarded-Encrypted: i=1; AL+hErHViqIyJn3bYgdXYf+4EA3TiiFlGEwdNC+PjJdbv83f8hHZ9cRYRWbTbJTUPGT0gzBevVO/LZSJAWL7Ntw=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uF0gRrQp98BYXj/ZBb4exV6CCx/6CxUgjeOxpFunk/BGfF+0I90
	UH8RfaOSNq/90FVyRxvdu9mK21uUNoQYKV9hIQAqKtx/LlSODnp3JM/oy1a885z4
X-Gm-Gg: AZFdTZfHFSJlLgldXisS2scKyjn2343osbyyfappRq2JXSXzHaSSMyk/NlpT81WLPYP
	GNXKe9Reb4m6snis2uWKZQgQGaPat7ulHIGvgL4H1R+keyYMZQtaGYJjaBAAS361xoCunJhW4u/
	2DS82HdrNjFHCqnesWoI93aVzvO+3rwax+THhTMEupN1CooxiJ2zcxa1dmlkKeJqjcZYz/zXUql
	0aWS3f/7ZBAD5jrQR1D/p7JLsEu/GDVgCaJtSvZql4S8RMxtPbH+ShMpBaowgib9dZfPM14fh5p
	EWnTN0pNFGwWIx/TT14gmWb0Vg3D8z4GAcxK25DbpWV9oaZYQPrKcjeyoZtqkD6V1vifVgSNZCg
	E/OV5BVb4CfFjeP1AOZiN831S44CznnCtS5K07pix/ftzNvA2b6UlU+JqpkPSEYVuPHVTNdmjn4
	3NQe6PuCiwF9kAN5t7YGsWltSfx4wMZZF4+Q/X7DZB7zLVgEBNRYaNpeaJXgAd7s6vTbwB3+Fyz
	AL7TD6jQ8bJu5tMheKZoNkFI1RxtRgMBvxHeKCVv5vZvIDIYMZDpdgfWmukbgoWelEdYUuI3rJZ
	WT8PehtNJLStm7NyUkVl64qqkLQWHnIezwddRZak0tYxaBnh
X-Received: by 2002:a05:7300:3119:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-3875213a1f7mr11585928eec.13.1796648329268;
        Mon, 07 Dec 2026 04:58:49 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm40291921eec.9.2026.12.07.04.58.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:58:48 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Yuwei Chen <2522445001@qq.com>, Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, Christophe Leroy <chleroy@kernel.org>, Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH] powerpc: fix device node leak in proc_ppc64_create()
In-Reply-To: <tencent_916651711436EA3FB7229259B356CA4A5D08@qq.com>
Date: Mon, 07 Dec 2026 18:28:14 +0530
Message-ID: <tskpuu1l.ritesh.list@gmail.com>
References: <tencent_916651711436EA3FB7229259B356CA4A5D08@qq.com>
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

Yuwei Chen <2522445001@qq.com> writes:

> proc_ppc64_create() calls of_find_node_by_path("/rtas") only to test
> whether that node exists. The lookup returns a reference, and the
> pointer is discarded on every path after the test.
>
> That call replaced a machine_is() test and never dropped the
> reference. It was later moved from proc_ppc64.c into this file.
>
> Save the node and drop the reference once the existence check is done.
>
> Fixes: 9dabbfbab312 ("[PATCH] powerpc: Create /proc/rtas, /proc/ppc64/rtas if RTAS exists.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuwei Chen <2522445001@qq.com>
> ---
>  arch/powerpc/kernel/proc_powerpc.c | 4 +++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>

LGTM. Please feel free to add:
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>


