Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52DD606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 10:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=loViINi0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfYkH2BQjz2xPb;
	Wed, 02 Dec 2026 21:23:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::42c" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796206999;
	cv=pass; b=e1srCtZ2G1wn2NSebENPKQvMQbFbay6J046YMBJam8pElFf/omhwiuMwqx8rdhKXqxWfcrO0DMdg4KDB6q/Ns4qTtlOB6hlGk4Napc1eCx5Y6l5WjUBQDMK9W+XOiLa8M9BpJdNFnRkFaX6V4ofguEi9XIi/gefNq1nSoMuqOeplzwIu7kvi/7eE+6Wm9I66mZXbBwBslXdrYrP5IcqHEMuEzj52s19kIQ5aY4whgmIu2sILyW1nq5m6AR/ihSG+dqqJ0xHqXPVJThGUSf4foGpDRPVQXRUyldPt6JHC29rXkmppmktuyCsDYmC94uZgSVewqWDekWLwngI9lvEz9A==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796206999; c=relaxed/relaxed;
	bh=s52JY8noihu9kLg+s4+TJDVZoCTse9gc/JkSA5S0/2Q=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=bs2hgFrEJkG7ehWNAvKYmEOvp8AGJJByzr8RaqqMkLLGAOeZZlTy4auYQbxaMiuiOmfhVIhTU76bKqbTLy/i9kh0iZpFQ19sID+R2YtTW+BgkLU0IjSrGr4sOxWzx67QTyiFqsHa4dplvAFtIQyPdfsmklvMxNV3sskm9yH3ky5vSpcdJVSxLmaX/MMKT1BHp8uYpw7bg3ozkCs8usaaoo3o99MfY4dT3LRoAhmhPaed5SpMV/dtpxjAoawlOb/RhayKZ1EJRiRvbn3T2vqxR069szO/dpv1T+ttkNl5d95KFwhIpP3+gK4sNuhramCyAhqqYeIQKTURgywMXTSNLg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=loViINi0; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com; envelope-from=jiangwenxiaomi@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=loViINi0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com; envelope-from=jiangwenxiaomi@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com [IPv6:2a00:1450:4864:20::42c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfYkG0lmxz2xLf
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 21:23:16 +1100 (AEDT)
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so8590855f8f.3
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 02:23:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796206993; cv=none;
        d=google.com; s=arc-20260327;
        b=A+9NHa83uBBI0F4vCOxwfQVsXsxQ1yTWd4g/Aaaq/M2XlEIfNQtW5xhpvWKRfpzSL+
         LQ5GsXc+AFB9/MQYLEe5uRil7jUVNgGqSlN+JSlkdYhclsW9NL8XwWnNF3QbkC5yqGbI
         N9ftu8bqvfV3RR7stJAEtHepIVfSVdYCJ/mQSGjIn1M5sSu0BRHldvLT2chT9sP/Lidv
         1yT+RG8tp4JlqivuOnn4uHZ5AimTzH5IQefmfnji0txmw59ghUQYQIxnHiGEeOocXSEc
         5XqCSt8XXLhIUdo+3DilpR8SKJQpkjX88yyAoEH1dz1YSdK/2odAvkzaaWZ58GR7tZyD
         BrYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=s52JY8noihu9kLg+s4+TJDVZoCTse9gc/JkSA5S0/2Q=;
        fh=alQdpc+j8cD2eoc2bWwsrEYNqiucsWTg1nfS2wpgWhw=;
        b=ACzwZ4Eh06iwnjrYykIXUp/Y/IxnkqsXFDTjN7TVI9oEo/Crn9Vy4C82FrU3oGYiMR
         avN2aTprvu2DuoWbjlgVDqIPtAWcGjf16taVvh4MaTE3qBlQPDfNa9w+Jj7xozjDAt86
         oy0LUfd5suL/WxSUZK3g/mo1Fhm8X0fnIqSAWHd6F2ilz3oFwHOhjXoCME+KzSMiWzQB
         zJNm4WWUrg5LfVYkFV3sDJlUyf5T+/MiKS+qyp0vxRicb2qFuuyYq1czgqetzPC8r6ss
         +RFRtJR3HTELR8dn+6VB0a5UoqUmQuzkRuT5MRpKMflIi3WwdR7EMnD298CjzAVMwhwx
         q6AQ==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206993; x=1796811793; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s52JY8noihu9kLg+s4+TJDVZoCTse9gc/JkSA5S0/2Q=;
        b=loViINi0xQzMcwGdta9wCc+ls2MOkmsUTr1AG71t4pBpqvyw735cbeO69kvz5OpS3t
         L49osSh7Z/gp1jLCMinPgbNCZQzKv5VaEVT4cdN+9oJ/gAQjytgqHj4jhZzXsCYaaWU0
         dgfktWK3EMlp7Jq9lvy+l6EoNKWM7a5zJdwyfRggjXUzjrHYfAhKM/cIIM89atpc8E/K
         mHDSvRucrpCyunjayceFdIyHkjLiZ31vB24LNodObx5yaPjrzvFAvmAL6GW5q9KR/MBT
         RsS2ye/cPY7c3Rt8GqtIFB2zCRXymlrvY/IQQj+t5HQIzXeWI0e7D+uESLTux65m9xx/
         Y0jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206993; x=1796811793;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s52JY8noihu9kLg+s4+TJDVZoCTse9gc/JkSA5S0/2Q=;
        b=k1mG21QjLxYM3JSgtuLbe3DcwvDi2wKHMkA0qyjRDt/5e8b1YM2WOFkXqnFmlDnzs6
         w/DxZ1L1wyZJ09OMXtJoM6AYo9u0lWNVQUFLPcyKqzhhiCCspbD2jy8k6HSVgff1lP5V
         FnICc9xSbeeIMPw9tbEOezQYLfJkCmZ5+hSvyPnRIUw6wONJAMn7QeE35rfIrpUJt2Ys
         gMq/XkhKfNDzFqqrSKmiv7EgVFcJymvGe2GEUBV9ImWUa2DDsQRN46K83vICk9NRGpuG
         yIAwLi23NgrVBZ/RpgWQ6FL378WSYSDtgEtUruD4D74wFoaKQiAXimGVej/LdWsB8X+U
         vZeQ==
X-Forwarded-Encrypted: i=1; AL+hErF0wnPc+wJ7hNEdgHrY1Y7WojhkURnWipOxVKJ1LqGNgkPFlgu3eN0i32VHCfx/Ug7cczcLUVQ0Yyq9bsM=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8k38B0SthiqoY0FbKEoZJnt4Y7+RF4mnToFFXBZRglss2zrrsd
	nmjLaNwTKB1T0h++s1uixQ1neGrfRQ/JulbuUJQnHzaY0BQg4dyhF41qu1OmD8bp1/q7DQ4pj9P
	mEChNTpQcmhY3hHDAgi6euuwlq/sgjhI=
X-Gm-Gg: AZFdTZdiJgvVIgSZzfGFyIclEP5IpA+rNAvp4vy2eGbkvgH0IPXxt5DmSMXrq0sMIn3
	s91iLYhUG+oY2akPBEHu6zcskcehr4e5wgVisozmP4Sm8JvT40Q66Xm0ZqJ2+WpP/Smp3Bfmlhd
	meId3KghKGL3ysOAxfgyoj4o1LIzRDrf8YJJ3UlXeFfGVBXMkxgKQuhuFTsX1VL0FikWG4z2qq1
	eL2n+1SXX7DvA0VkNyGaUwq2yurf6vnDf2bzq/H1qF8SbGNwSczy97wCGhKEp2SCmVxHkGtyAyS
	Xsw6Ded14D+qvqMpuVBV6RHXgbu0Gt9l2k8RTaKWUZEoQSAvFg5NWWM4I7tiBW8+v6DknQP52Zf
	BINL/oZsOPl+wm0mZRN4yF0n2ckKSkx3qFrbqmLVD8Empcp2FGZ6PrkXSe5U=
X-Received: by 2002:a05:6000:41cb:b0:4ba:a47a:f21d with SMTP id
 ffacd0b85a97d-4baa47af4fbmr44278669f8f.1.1796206993464; Wed, 02 Dec 2026
 02:23:13 -0800 (PST)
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
References: <20261107134953.748622-1-jiangwenxiaomi@gmail.com>
 <20261107134953.748622-10-jiangwenxiaomi@gmail.com> <949c3260-6740-4dfd-9ab7-b50c3f471497@kernel.org>
 <CAHKocdEU6x7UKuQ7aSLLyFWAc=M65uDGYextPuRHwKYfk+VbyQ@mail.gmail.com>
 <cc385674-f679-44ff-9ade-de6f4d8094b5@kernel.org> <CAGsJ_4wuVMASQ=Ns2tsCj4O_Nq487+-MqV7b6AgEyxmxsUM9RA@mail.gmail.com>
In-Reply-To: <CAGsJ_4wuVMASQ=Ns2tsCj4O_Nq487+-MqV7b6AgEyxmxsUM9RA@mail.gmail.com>
From: Wen Jiang <jiangwenxiaomi@gmail.com>
Date: Wed, 2 Dec 2026 18:23:00 +0800
X-Gm-Features: Aa3M54oW9ETZHWU6G3O0A4CA_DDAT14kK5WNIroS5nztAcEj5RKT11Pahwhv7HQ
Message-ID: <CAHKocdEXb+UfSi7r+HAy+PJa+8ApmFjkK4f8f9Dh9fhYssiE4Q@mail.gmail.com>
Subject: Re: [PATCH v12 09/10] mm/vmalloc: map contiguous pages in batches for
 vmap() if possible
To: Barry Song <baohua@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, akpm@linux-foundation.org, catalin.marinas@arm.com, 
	will@kernel.org, urezki@gmail.com, linux-mm@kvack.org, dev.jain@arm.com, 
	ryan.roberts@arm.com, anshuman.khandual@arm.com, rppt@kernel.org, 
	leo.yan@arm.com, xueyuan.chen21@gmail.com, chleroy@kernel.org, 
	maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, ajd@linux.ibm.com, 
	jiangwen6@xiaomi.com, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 at 17:45, Barry Song <baohua@kernel.org> wrote:
>
> On Wed, Dec 2, 2026 at 5:36=E2=80=AFPM David Hildenbrand (Arm) <david@ker=
nel.org> wrote:
> [...]
>
> > >
> > > Hi David,
> > >
> > > Thanks, the analysis is right. This patch sets VM_UNINITIALIZED on th=
e
> > > area until the mapping is complete, so show_busy_info() skips it the
> > > same way vread_iter() does, and clear_vm_uninitialized_flag() orders
> > > the stores to area->pages and area->nr_pages before the flag is
> > > cleared. So this race is covered as well.
> >
> > Is this patch already upstream or could we still add Fixes and decide o=
n stable?
>
> It's still in mm-new/mm-unstable, so I think it's perfectly fine to
> add a Fixes tag?

Yes, the tag would be

Fixes: b944afc9d64d ("mm: add a VM_MAP_PUT_PAGES flag for vmap")

David, do you think it should also have Cc: stable?

Thanks,
Wen

