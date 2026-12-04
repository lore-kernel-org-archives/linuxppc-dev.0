Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 197CC606A682
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 17:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=K7gxk+lb;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CRySBF0K
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgyvv5wLqz2y32;
	Sat, 05 Dec 2026 04:21:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796404891;
	cv=none; b=XaQzX8iuq9A8gPw3mk/ka5KED3Dr1iVoCsjcuDtC60b1x0eUjSjLa6YJ+Pn4sCXRCZcM7bsSzR/naIruCvcJmVTRe8HU0A7iY3GQ8visW4zbcjvq3OgDk56TCU0RYK4UxlkrzKJSNHW/0ynOMMIm8Xa2TKwvoe645x78j7p1M431tJzsiqSF106trYWxEHYFjwx0TiLH7a6rbX+oe/Urds6l8AgJ/zGgVdG9KCifpZwYztqiqyr4V7zhmio/HpNLsH++KbRLieChadMAko10xEwLxJq+1lmN2zH61FQ/uoontkp0MsU4LOs6/h3go2HiPOAdpLB6yo8qCH56QZyGhg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796404891; c=relaxed/relaxed;
	bh=xwjURuJRzDSfaNR3nyo8LIobEkA35XDfntyi6/ZIHZw=;
	h=Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=g7OZHNuZa45ISWEV7H4WrkbS2DBUfUiNaTlxeCe8naMdqAjDNuzhP5bDwvESnRX/kY9BxpmBWChZNU36N+n1O8nXWt8a8VA6t8oSjzZ9XH0AOQ4nz0SSrqhblzaCOUX95kXy7kdf9XQ6notrsojvqGg1bHl8PN3+D6+DeVskCelSpjySdl5Qm1aTGAHfA3rcco8H7yKgbP8kWqu0z0oZbnfymvXfuZ9P9czaAgvuNWr3cZX6fIuMOWeKtdmq4p6wNiHpF/dr7TVBKHnH4i0n/Dpn1CLH0NJJrjEbSphzJQCUhwCQjUWG0PbYNHxsdGTl8P6l+eYwfxHOjDeL8xDZZQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=shazbot.org; dkim=pass (2048-bit key; unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=K7gxk+lb; dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CRySBF0K; dkim-atps=neutral; spf=pass (client-ip=202.12.124.155; helo=fhigh-b4-smtp.messagingengine.com; envelope-from=alex@shazbot.org; receiver=lists.ozlabs.org) smtp.mailfrom=shazbot.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=K7gxk+lb;
	dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CRySBF0K;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=shazbot.org (client-ip=202.12.124.155; helo=fhigh-b4-smtp.messagingengine.com; envelope-from=alex@shazbot.org; receiver=lists.ozlabs.org)
X-Greylist: delayed 435 seconds by postgrey-1.37 at boromir; Sat, 05 Dec 2026 04:21:27 AEDT
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgyvq4n7Wz2y2f
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 04:21:27 +1100 (AEDT)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 15A187A0111
	for <linuxppc-dev@lists.ozlabs.org>; Fri,  4 Dec 2026 12:14:08 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Fri, 04 Dec 2026 12:14:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796404447;
	 x=1796490847; bh=xwjURuJRzDSfaNR3nyo8LIobEkA35XDfntyi6/ZIHZw=; b=
	K7gxk+lb/Ahuhzm4B0MLCbUbMhqDYYo6TG7Ps9cKs9AU/lGwhmrS7iASKayHRjiA
	ZEWkboaEFvL3zEQyKjNaSVdIaUBEzyKeSTttUV7PiKHtfI/Kg80hlcDF4/BY6ZIn
	mRN2jQ7gqK342DR8sd5sFbpNV+ys6bEzt6mu884rVyqHmUjUOLvr2AuH+HMHV/uh
	UAp9tEZRttEaCToaIzfce0x6yroKkAuehhCVMKhEFR8R21sEqWWvSavOLzdjUeJl
	RTbTOHqmoLgEvwl05ptluszpuN1o/0Gxq5IpmHGWHKbt0fKj74bUW8e3I8YIXFpN
	haCRSJ6naZ7DsdaAlk44dw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796404447; x=
	1796490847; bh=xwjURuJRzDSfaNR3nyo8LIobEkA35XDfntyi6/ZIHZw=; b=C
	RySBF0KGLrvLFN34+Bo+ymQLwXwM05GQosPxOzKt7po8MBKc7YupcUd3Apsn7hSF
	jBJZ+xjMjVInyFA63MYl+VAwYcV0Wmbnaubgr6vD4CBoqFEFlXYJZKhmewHkOPaG
	qG4RANRnU4uGba7M8mgvZUpjhAHbDcbe6pIvdTPVir4NrvRafUJa+5ZPZscxScrX
	Pcdt/xgsAQzmrgI9jbhfgExhvUZleoif+RrzoIyR9KJD4tvROxu8yPFKIiGEAIoC
	HgKIr88Km3MCqaIGqvFk0/DS9VxqrU4l+fY2s+ptXYuWUlaXxL0QYrSWsSxyaXSI
	SJABghMkEUmrAN3xq4/VA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796404447; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+;
	rt=PGxpbnV4cHBjLWRldkBsaXN0cy5vemxhYnMub3JnPg==;
	s=fm3:rsa-sha256:TO0JIkyEZVi8HGh5GpTn6Hpzj+23pm99xBdenpUEmKR0rim
	Ct1BL2St4lWc5C4mdRitIkkRrB6jorTya8xVwrxvZLGFceugWR9Nu4KxstXXqFdX
	S19aFw39LfR+N8wYcHEJ5VWlJNtFtygat1qTWLJoPY0Tw3KmibzKgf1Rb0btHYO4
	5sQdGUNilUqedIkmKagHoezQVxdjr3RPxuDp1dKMCBwi4K8F2BxeeveH/BUzFzDh
	bf7T+A88c+ZqQ4VB732Cmf1N+nqCqxtAHC3ECiuKwxpIPmnqYZEO26b95S4YlvKs
	VqSEiX3NN06moxhUGjjGXDDNvftQT0KT4apJZ8A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:E+dxJruvJSHyJ/33JKB2Oc2j8AfKzLgUfKJa2vG6yD8=:50aX+NTneBBM4A465qHlnRhbqGvkqjxDfkz8Ht7GRvg=;
X-ME-Sender: <xms:3vQSazY5wsbJUblppm9KnwD9ZCTFECYxEiUQD75fL9hUDMkGriNuQw>
    <xme:3vQSa4ZX44qnPUGhdj6OS9CXZFQ1t1DOGu7qY2wukd9peqwWuESb-oiDVgUvPyvQW
    wR9R8U25nUPLY1lV7ZmvIZ07DJuBgB157T6AsBm27h_9czeo6fJ6HQ>
X-ME-Received: <xmr:3vQSawwRt9rz1CiWUC7GhmlCHJoUHOcbhMsyT5tOsicKOrsON6BobJaItrr0Vw>
X-ME-Proxy-Cause: dmFkZTE8XhQQHu2knbaHjxXcs4jS+3Kg7fW5yNrXr8HjeE8uMC6D7YuZEbhgF0F9EpwDzY
    hmJrcvnSWUKzq36ADFdX0CeYsIC9JqqZhEkWkAErmOkTy4+rVN7OEpjIRaFQwq6NSIfewo
    OQa9bt7PA7yG4yb0ICDjrvVVQY/3yp78TPopN2Ww2+32yLhaAMn/ElceQr1J39PBFbI8Tx
    IfyG0bhCiCACKnNi6R0luKTVo+8BZr7zU6PemhC1/Kl4r2lbIUpnOFkF+fk29fqR6+NANv
    4kciumHEEtGkx1FMjZJF0WoWBsOdhzfCaYM5yTkDkot0tRNDQVTUVKJn+IDosqJakoc9KL
    latQSD3HrAVfTJlUX7RqoM0IeRzG5hKKLCG0Dr6+gwVJilhWneBdDg6x8vPuizIOl8bJBF
    jywLZHOH3+EbRAD6jr/sbYIQSM3UjwhSNxC5WffZppu6QUn5hl29frVbxBa4Y7dcXTJTog
    RnYQ63Du2IBlgkCKmxN2h8hTwaT5eXVRo2CIZBa/r8yryPwh4MyJ4MtZZ2vPwSb61T3Fqk
    eUMSxmwUbnsF4fsYzyNdP2Xu3tctSagauK/yIw329cZSGEImPhzzdb0rTVfuvRpjxdzVMS
    +Bv3BHJNVJy9w958MnHbWYJ1iLv54BWi7b5tuCs7PqaBQQqaH88+Nyl3MOGQ
X-ME-Proxy: <xmx:3vQSa8caxXpustIlxST1uWtDJH8uC2ZRcFoX6bDUL-Bck42ojXRVJw>
    <xmx:3vQSa97y6SanveWdbi4jmKuWnp7aSXhXi9HZ9KNm5YdFtqbNWnDJDg>
    <xmx:3vQSa5Ji8IxE6V_YNwrP8YBZKXctr8Lgr_wpRA-BlwiZa1MY-eMTcQ>
    <xmx:3vQSa9xnz2y_J4VXCSvKtSHVY0mV1lZUSfIc9Up15xjwF7NIhz5vsQ>
    <xmx:3_QSa_mOMJ8-VjIFjm9TGEn6VwP-7b4ODHmkg2j4PYCjVETmx2l_8y7p>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 12:14:05 -0500 (EST)
Date: Fri, 4 Dec 2026 10:14:03 -0700
From: Alex Williamson <alex@shazbot.org>
To: Suyuan Wang <shyckless@gmail.com>
Cc: tpearson@raptorengineering.com, maddy@linux.ibm.com, mpe@ellerman.id.au,
 linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org,
 linux-kernel@vger.kernel.org, alex@shazbot.org, maddy@linux.ibm.com
Subject: Re: [PATCH v2] vfio/spapr: Check the whole IOVA range in
 VFIO_IOMMU_MAP_DMA
Message-ID: <20261204101403.6ab8973b@shazbot.org>
In-Reply-To: <20261201205558.1318-1-shyckless@gmail.com>
References: <20261201205558.1318-1-shyckless@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


LGTM.

PowerPC folks, please ack the macro change.

Timothy, please review.  Thanks,

Alex

On Wed,  2 Dec 2026 04:55:58 +0800
Suyuan Wang <shyckless@gmail.com> wrote:

> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> VFIO_IOMMU_MAP_DMA checks the request with iommu_tce_put_param_check(),
> which only checks one page against the DMA window:
> 
>     #define iommu_tce_put_param_check(tbl, ioba, gpa)          \
>             (iommu_tce_check_ioba((tbl)->it_page_shift,        \
>                             (tbl)->it_offset, (tbl)->it_size,  \
>                             (ioba), 1) ||                      \
> 
> tce_iommu_ioctl() then maps the whole size:
> 
>     ret = iommu_tce_put_param_check(tbl, param.iova, param.vaddr);
>     ...
>     ret = tce_iommu_build(container, tbl,
>                     param.iova >> tbl->it_page_shift,
>                     param.vaddr,
>                     param.size >> tbl->it_page_shift,
>                     direction);
> 
> tce_iommu_build() and tce_iommu_build_v2() write one TCE per page,
> entry + i for i up to the page count, and nothing below them checks the
> index. On PowerNV, iommu_tce_xchg_no_kill() goes through pnv_tce_xchg()
> to pnv_tce(), which for a single level table ends with
> 
>     return tmp + idx;
> 
> where tmp is it_base. So a mapping that starts inside the window and
> runs past its end writes TCEs past the end of the table. Each of them
> holds the host physical address of one of the caller's pages plus
> permission bits. v2 also stores the caller's userspace addresses past
> the end of it_userspace, through the same pnv_tce() lookup.
> 
> To get there the caller needs an enabled SPAPR TCE container with a
> group attached and valid memory behind the whole range (preregistered
> for v2), which is what QEMU sets up for device passthrough.
> 
> VFIO_IOMMU_UNMAP_DMA already checks the whole range, as
> iommu_tce_clear_param_check() takes a page count. Give
> iommu_tce_put_param_check() an npages argument too, and pass the number
> of pages being mapped. tce_iommu_ioctl() is its only caller.
> 
> This relies on commit 0b271f7d7f5e ("powerpc/iommu: Fix the overflow
> validation in iommu_tce_check_ioba"), before which
> iommu_tce_check_ioba() ignored npages, so stable trees need that commit
> too.
> 
> Found with a static analysis tool and checked by hand.
> 
> Fixes: 5ffd229c0273 ("powerpc/vfio: Implement IOMMU driver for VFIO")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> Compile tested only (powerpc64le, powernv_defconfig, W=1), I don't
> have a PowerNV machine to try passthrough.
> 
> Changes in v2:
> - Extend iommu_tce_put_param_check() with an npages argument instead
>   of adding a second iommu_tce_check_ioba() call (Alex).
> - Cc powerpc folks, the macro is in arch/powerpc/include/asm/iommu.h.
> 
> v1: https://lore.kernel.org/all/20261113-vfio-spapr-v1-1-e3107da71f5c@gmail.com/
> ---
>  arch/powerpc/include/asm/iommu.h    | 4 ++--
>  drivers/vfio/vfio_iommu_spapr_tce.c | 3 ++-
>  2 files changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/powerpc/include/asm/iommu.h b/arch/powerpc/include/asm/iommu.h
> index eafdd63cd6c4..33583dfca9e8 100644
> --- a/arch/powerpc/include/asm/iommu.h
> +++ b/arch/powerpc/include/asm/iommu.h
> @@ -306,10 +306,10 @@ extern int iommu_tce_check_gpa(unsigned long page_shift,
>  		(iommu_tce_check_ioba((tbl)->it_page_shift,       \
>  				(tbl)->it_offset, (tbl)->it_size, \
>  				(ioba), (npages)) || (tce_value))
> -#define iommu_tce_put_param_check(tbl, ioba, gpa)                 \
> +#define iommu_tce_put_param_check(tbl, ioba, gpa, npages)         \
>  		(iommu_tce_check_ioba((tbl)->it_page_shift,       \
>  				(tbl)->it_offset, (tbl)->it_size, \
> -				(ioba), 1) ||                     \
> +				(ioba), (npages)) ||              \
>  		iommu_tce_check_gpa((tbl)->it_page_shift, (gpa)))
>  
>  extern void iommu_flush_tce(struct iommu_table *tbl);
> diff --git a/drivers/vfio/vfio_iommu_spapr_tce.c b/drivers/vfio/vfio_iommu_spapr_tce.c
> index 1c0eec228cc6..f92db3c2f02d 100644
> --- a/drivers/vfio/vfio_iommu_spapr_tce.c
> +++ b/drivers/vfio/vfio_iommu_spapr_tce.c
> @@ -948,7 +948,8 @@ static long tce_iommu_ioctl(void *iommu_data,
>  				return -EINVAL;
>  		}
>  
> -		ret = iommu_tce_put_param_check(tbl, param.iova, param.vaddr);
> +		ret = iommu_tce_put_param_check(tbl, param.iova, param.vaddr,
> +				param.size >> tbl->it_page_shift);
>  		if (ret)
>  			return ret;
>  


