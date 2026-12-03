Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A9A606A32F
	for <linuxppc-dev@archiver.kernel.org>; Thu,  3 Dec 2026 03:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTaxvI9Z
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jg0w34XF8z2xQD;
	Thu, 03 Dec 2026 14:48:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::631"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796269699;
	cv=none; b=PwfGiCT7HiM9Uc+nwrtmwaFKgd9EFbIVjXewTZKu0WjUCBEj3hJlNaRr+jVTWOL8141ZOaKz2ekCDBEIVKUk4R5IKs+weo0C+WMGtdTSndnpskYAMvoyBBrrOBD8NQxZNDEGPQ6fMaxcoXatF0lzFlllGn+pXALlIavzk4gOIv6oz/sOAgDBEUrE00gkr0iEL48ziE6+4ugqCVRdM8F8iKThgkDJzFHXyvxOQPxOStxvPq0l1mTbXzPc+ZCDeUVi+ORnRNx8KnYTOQ7MQODJYVMHZP77zDoRUz91b4OA3RoUo4Qu9eskdXYGyAnIVilm1Z54U2q0ZDDpCcysqhfiBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796269699; c=relaxed/relaxed;
	bh=kmPWFBoiK3tZDn0ebeS4tK2g8ICNSxSUBs7D2bNMNV0=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=TeI8H19O6+EewCbyKeHHCibTA57kjxDA5VkydfGUB7eOHVyL+WOBML+XHZXC77VNLLmgALIOA3esrRW6mJZ9bTTYIPHFq0I6/s68tGWumMm6hFGhPmpN/wzNEAo13C6A1bUbvFaAuO6NS2TjEdtFihWC6jLVu8UdCpPEr6Vo0PewLO56ciGnb3ZYxmEyc7GrJJspM1pVS0GYPJo+yXkx8OGUOPkMmnsYV6w4FSbhO6FOf0ipTkAVwMxt7TTpu4WSxLz6akayJbzT8DjXH0uHAI3NkjcfeyEH9B2lhQz6jjJcYLyPRn/CMFxHe1FB9sWtDY4u16imscwU+en+X3/rig==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTaxvI9Z; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::631; helo=mail-pl1-x631.google.com; envelope-from=mkchauras@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTaxvI9Z;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::631; helo=mail-pl1-x631.google.com; envelope-from=mkchauras@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x631.google.com (mail-pl1-x631.google.com [IPv6:2607:f8b0:4864:20::631])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jg0w22HKFz2xM9
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 14:48:17 +1100 (AEDT)
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f037bc348dso108225015ad.0
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 19:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269695; x=1796874495; darn=lists.ozlabs.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kmPWFBoiK3tZDn0ebeS4tK2g8ICNSxSUBs7D2bNMNV0=;
        b=pTaxvI9ZRSIzqjSHkUsO86B/qerUuH/M21028P2PTtkStOEkZ6J56bzMyAfTGI5xuX
         0v4ZPggOmTcU9vmzBZhdf3qdURjuM2NnhGZOnkTTB0iG6DL1r5hr5UEFpMs6X5pE33vv
         hNtmyHKn9vY/pyTYB/p1GLGiG41RePdWY01QKHu6Sxh1mhud0atIgD4iqmWUsVLX6UTm
         uGhlGPRKCzesmBry3udTszI2neCy+dxsd46R9NUJNrM3lqmOQTrKiZM8tzc3pAWA89oW
         EUx9Ovov8cjEwIG0eEKEeSJTr5s3O9URBFUMMmKCyidVvrxd6WsCWspue3zD/ul/zwPv
         e4ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269695; x=1796874495;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kmPWFBoiK3tZDn0ebeS4tK2g8ICNSxSUBs7D2bNMNV0=;
        b=gv/loYVoYOitHyxI1dDY0ui36eTcFfiAf67TedsE7MmHGZx0UAj/EgkuGgz0xF+T7m
         IGPXXVChkEEshHBBJP8ZPjAf+kdfvMS2gTB0zKRutpfxnP4Gj8WGgkdAgP1H5YdIvf/u
         LCE1w2alR15gSmxPWBDOHWGMHsQWSmqGAixhmSSdS0ghoMbYIwqnJVy3goC4T3LvwYy/
         loGrN+j66kBREjjOuU1NZDxCS4U2DXxSxmrM3LRzYV/OLaXrNQ/C4w4xcrmnZzEMUBlX
         CBpEpZeGNyCmxhsCx/o8AXX1UUkcvg0ngtk9BXShkNUD2GuAzWmffvyARLl++KWajEFY
         nGqA==
X-Forwarded-Encrypted: i=1; AL+hErEoELWVCBCcjE2YLyGmY9ciKUOZF803Du4Eqccu5oYsi4dXNMQc2FGz/Uy+uRWKhrfopLSkPnu8XC6tSqM=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+Hj/Gk5W5AWbVZWpbJUtBirWeRajlbJDJQsF5YLkOgOooguMax
	JmSJhXcNMhMxOQIV994sjhcVYt32/jYAjRdemX6YdrEuItOGQ12SXYtW
X-Gm-Gg: AZFdTZdWnOPfbThHcW4u6etn0uuOjSyWcNSU8xUmdf8JkxoIFoSGD+gYuqjcE5rVyIo
	0/vWV69qwcmfFfJD1NYe2Uc86Y/P3B5BE8nGrkSUoQG+K1G+V6pHJmUYdDYv3EPN5mXelHcl0k6
	IKXxTNaM1kXk6nGcdyxTAAh6jXRsbqx57D2D09eOy30inTWiJ/ub4VYUvIieahSy14lNouXZ7zP
	0ew+o+Nma71Ksc6ufEUAn9IuZbKth7TXMcjMV4QTj5mFE+qeaGP2xhZmMke5ckUs5XQQjVLLWiH
	O6KbFV4o4zT+3aVYVg0DrIlrD2FPRNVPEyWfaP7uhFKq82SpombQ4L9olXydr7yLTPHo+w4S6ot
	Da2tw2LOGI7/XF/DNb3H3ucUGQ/DdCuRsrmnFNMMdhjhBHzbJDyzjdxa2/58aSFZYldamMGojxP
	tiDOoxXLcV1XuehHc3MOTJBuv7kDerCXf+0/KCjVzLQAtF6SvRjgN4ZCsZllmK1/D2VF/4nBEka
	RZwSCev7VRQF1Ry+1GskVqq9hDg6CvMYLbSy1RhXhIMGiEVrRXSwO/oeEOUZC/Ww2kFbdFd3ivT
	djik6ESenAydwf6VAmsGH9jX2RJTunkFf6Cmh9LpITJjrbGtigl4WgTT/KXk7pYhvY4OI1SuTom
	N
X-Received: by 2002:a17:903:2308:b0:2f1:950d:f7df with SMTP id d9443c01a7336-2f1950dff25mr11902875ad.1.1796269695239;
        Wed, 02 Dec 2026 19:48:15 -0800 (PST)
Received: from li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com ([122.161.48.149])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0c1430b9bsm155020705ad.0.2026.12.02.19.48.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:48:14 -0800 (PST)
Date: Thu, 3 Dec 2026 09:18:05 +0530
From: Mukesh Kumar Chaurasiya <mkchauras@gmail.com>
To: FUJITA Tomonori <tomo@flapping.org>
Cc: ojeda@kernel.org, a.hindborg@kernel.org, acourbot@nvidia.com, 
	aliceryhl@google.com, bjorn3_gh@protonmail.com, boqun@kernel.org, chleroy@kernel.org, 
	dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net, 
	linkmauve@linkmauve.fr, linuxppc-dev@lists.ozlabs.org, lossin@kernel.org, 
	maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, ritesh.list@gmail.com, 
	sshegde@linux.ibm.com, tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	rust-for-linux@vger.kernel.org, FUJITA Tomonori <fujita.tomonori@gmail.com>, 
	stable@vger.kernel.org
Subject: Re: [PATCH v1] rust: bug: use the WARN_ON() helper on powerpc
Message-ID: <axDlwxgajnVZkk3X@li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com>
References: <20261202044915.1463133-1-tomo@flapping.org>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202044915.1463133-1-tomo@flapping.org>
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 01:49:15PM +0900, FUJITA Tomonori wrote:
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
> 
> Commit 73b741adb264 ("rust: Add PowerPC support") allows CONFIG_RUST=y
> on powerpc. But powerpc does not define ARCH_WARN_ASM and
> ARCH_WARN_REACHABLE, which warn_on! needs, so the build fails:
> 
>   error: no rules expected `ARCH_WARN_ASM`
>      --> rust/kernel/generated_arch_warn_asm.rs:1:28
> 
> Until commit 59cf3a5bda61 ("rust: sync: add SRCU abstraction") added
> a user in the kernel crate, only binder used warn_on!, so the default
> build worked. Now every powerpc build with CONFIG_RUST=y fails.
> 
> Use the WARN_ON() helper on powerpc, as LoongArch and ARM already do.
> 
> Fixes: 73b741adb264 ("rust: Add PowerPC support")
> Cc: stable@vger.kernel.org
> Reported-by: Link Mauve <linkmauve@linkmauve.fr>
> Closes: https://lore.kernel.org/all/as08wgiYOGOx5Jzo@desktop/
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
> ---
> A patch that adds ARCH_WARN_ASM for powerpc was posted [1], but
> it has not been merged yet. This patch makes the build work until then.
> 
> [1] https://lore.kernel.org/all/20260922054311.906816-1-mkchauras@gmail.com/
> 
This has been picked up for next release. 

Regards,
Mukesh
>  rust/kernel/bug.rs | 18 +++++++++++++++---
>  1 file changed, 15 insertions(+), 3 deletions(-)
> 
> diff --git a/rust/kernel/bug.rs b/rust/kernel/bug.rs
> index 3b40b0bd37b5..4e4e370237f7 100644
> --- a/rust/kernel/bug.rs
> +++ b/rust/kernel/bug.rs
> @@ -9,7 +9,13 @@
>  #[macro_export]
>  #[doc(hidden)]
>  #[cfg(not(testlib))]
> -#[cfg(all(CONFIG_BUG, not(CONFIG_UML), not(CONFIG_LOONGARCH), not(CONFIG_ARM)))]
> +#[cfg(all(
> +    CONFIG_BUG,
> +    not(CONFIG_UML),
> +    not(CONFIG_LOONGARCH),
> +    not(CONFIG_ARM),
> +    not(CONFIG_PPC)
> +))]
>  #[cfg(CONFIG_DEBUG_BUGVERBOSE)]
>  macro_rules! warn_flags {
>      ($file:expr, $flags:expr) => {
> @@ -49,7 +55,13 @@ macro_rules! warn_flags {
>  #[macro_export]
>  #[doc(hidden)]
>  #[cfg(not(testlib))]
> -#[cfg(all(CONFIG_BUG, not(CONFIG_UML), not(CONFIG_LOONGARCH), not(CONFIG_ARM)))]
> +#[cfg(all(
> +    CONFIG_BUG,
> +    not(CONFIG_UML),
> +    not(CONFIG_LOONGARCH),
> +    not(CONFIG_ARM),
> +    not(CONFIG_PPC)
> +))]
>  #[cfg(not(CONFIG_DEBUG_BUGVERBOSE))]
>  macro_rules! warn_flags {
>      ($file:expr, $flags:expr) => {
> @@ -106,7 +118,7 @@ macro_rules! warn_flags {
>  #[macro_export]
>  #[doc(hidden)]
>  #[cfg(not(testlib))]
> -#[cfg(all(CONFIG_BUG, any(CONFIG_LOONGARCH, CONFIG_ARM)))]
> +#[cfg(all(CONFIG_BUG, any(CONFIG_LOONGARCH, CONFIG_ARM, CONFIG_PPC)))]
>  macro_rules! warn_flags {
>      ($file:expr, $flags:expr) => {
>          if false {
> 
> base-commit: 82d8023ec40420ed61d7a96a173ef862741f1753
> -- 
> 2.43.0
> 

