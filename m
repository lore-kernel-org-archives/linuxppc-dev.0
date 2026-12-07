Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4130606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 06:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2xKrHOG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjXWd3jSbz2xlh;
	Mon, 07 Dec 2026 17:39:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796625565;
	cv=none; b=lVye1XKck0kt/9kOAFCRsd2RxuhhZ8XkKQpYB1sqH3VxdsR1DQhmQR9hXhnO0K6b+gyQBeCp/v32RcXkf3v9jxTUvvrStmiB6U4H1NKNZk7t+/6ge7+O7vVAPYB6h3/ZzQMokH8bPoO1rnYIKLuqJsUB7J1gNNHT0nBtW/PvGVWrzZy93jLDAsFs3zrKmkreXDUH0RX+ESZwhhGaFQFXQbMRrfo0aCp5zZ82X84LQxqGWBmzUvEwYEnEOkC87U8SD8VNDLG3xvaeQ8WYanQX1IRA2lqciEwAVBxbGXJnCTaKbJ7oIPXbMXWJGoIDrrnpGOOjdILRceR/CzlR81RjdA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796625565; c=relaxed/relaxed;
	bh=Fom4VV0rbBGDbu372Skl+1Gs0Z/ntzUMaDoVR7WJYAg=;
	h=Message-ID:Date:MIME-Version:Subject:To:References:From:
	 In-Reply-To:Content-Type; b=A/NSBd6fRcYh4ik0mc+KwfXepo4v1G48BMzswoTiFYyRnT4v3aF1jBrFlgFJxcZcLFivtn/M3vslv75Jd/aI+BX7sRP2k7WowvxrMs7x08IuoBZqZ4BKIGxHcWI5pEUWB8gmmpYcJRLGd9EzEM8sZYq1iaO6nmPw/qff8ehgGRYJIhuV30GShp4wJQzdR788E2onofYXsYKBLsMtv20jTIYeOpJPHoUJxG/QNjVKhAJRVtfCmtTtGgYCs2DhqmwoU3ymiw0RJD1XdJahiwP39jvaNSb2ZeZjFEk43RD5X1PjPED3UJGJZTn+W3dwArow2MLz8vqpg+egnLpbJkCwEg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2xKrHOG; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2xKrHOG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjXWc3xcxz2xNC
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 17:39:24 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 76A9943F11;
	Mon,  7 Dec 2026 06:39:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B1A91F00936;
	Mon,  7 Dec 2026 06:39:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796625562;
	bh=Fom4VV0rbBGDbu372Skl+1Gs0Z/ntzUMaDoVR7WJYAg=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=l2xKrHOGQ6DwqnSU0LtT/xQC8eEdEqVfYWlgooY/xMV+cuMkicLEBPdM/ofGkLamS
	 iV9AeWxoY0inhqGYdMykxeQrgkadUpjVilFeRdKixsOer/JgbFhzNQ4ORXQ8fDI4xr
	 XY8BIAmA8cs4jckDiPYBOMr4smfVavRrrV0r+NEQ6b+T5A5eGQsBUCO1DoZ5U624GF
	 5XtFIah2wpKGc536Om+CH3dkq0cGJvZBIIi6iefZIlnNhtDahYRoTbUPvk6i1CLXD3
	 0tlf2V5sWbU6QH+1f96qV9kNUfjnWh/XvkSrdYlMW6VxRspup5dKlbSidIf0qJvlL9
	 e45vZ5f/mrmiw==
Message-ID: <68c69b8f-8b68-42b9-a977-d8f067491735@kernel.org>
Date: Mon, 7 Dec 2026 07:39:18 +0100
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
Subject: Re: [PATCH] powerpc: {include,lib}: replace GPLv2 license headers
 with SPDX-License-Identifier
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 =?UTF-8?Q?Miquel_Sabat=C3=A9_Sol=C3=A0?= <mikisabate@gmail.com>,
 linuxppc-dev@lists.ozlabs.org
References: <20261206214031.196317-1-enelsonmoore@gmail.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261206214031.196317-1-enelsonmoore@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 06/12/2026 à 22:40, Ethan Nelson-Moore a écrit :
> Several files in arch/powerpc/{include,lib} contain GPLv2 boilerplate
> text in their header comments. Replace this text with
> SPDX-License-Identifier comments. Also take the opportunity to fix a
> few formatting issues noticed while reviewing these changes, and remove
> the (outdated) file path from the header of one file, which is bad form.
> 
> These changes were largely scripted.
> 

Licence changes must be copied to Thomas Gleixner <tglx@kernel.org> and 
Greg Kroah-Hartman <gregkh@linuxfoundation.org> and 
linux-spdx@vger.kernel.org

See https://elixir.bootlin.com/linux/v7.4-rc2/source/MAINTAINERS#L15351

> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
> ---
>   arch/powerpc/include/asm/edac.h        | 7 +++----
>   arch/powerpc/include/asm/ehv_pic.h     | 5 +----
>   arch/powerpc/include/asm/kgdb.h        | 8 +++-----
>   arch/powerpc/include/asm/mpc52xx.h     | 5 +----
>   arch/powerpc/include/asm/mpc52xx_psc.h | 8 +-------
>   arch/powerpc/include/asm/rheap.h       | 8 ++------
>   arch/powerpc/lib/rheap.c               | 7 +++----
>   7 files changed, 14 insertions(+), 34 deletions(-)
> 
> diff --git a/arch/powerpc/include/asm/edac.h b/arch/powerpc/include/asm/edac.h
> index 5571e23d253e..5a0a4c3883d7 100644
> --- a/arch/powerpc/include/asm/edac.h
> +++ b/arch/powerpc/include/asm/edac.h
> @@ -1,13 +1,12 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
>   /*
>    * PPC EDAC common defs
>    *
>    * Author: Dave Jiang <djiang@mvista.com>
>    *
> - * 2007 (c) MontaVista Software, Inc. This file is licensed under
> - * the terms of the GNU General Public License version 2. This program
> - * is licensed "as is" without any warranty of any kind, whether express
> - * or implied.
> + * 2007 (c) MontaVista Software, Inc.
>    */
> +
>   #ifndef ASM_EDAC_H
>   #define ASM_EDAC_H
>   /*
> diff --git a/arch/powerpc/include/asm/ehv_pic.h b/arch/powerpc/include/asm/ehv_pic.h
> index dc7d48e3ea90..7a50bb424ced 100644
> --- a/arch/powerpc/include/asm/ehv_pic.h
> +++ b/arch/powerpc/include/asm/ehv_pic.h
> @@ -1,11 +1,8 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
>   /*
>    * EHV_PIC private definitions and structure.
>    *
>    * Copyright 2008-2010 Freescale Semiconductor, Inc.
> - *
> - * This file is licensed under the terms of the GNU General Public License
> - * version 2.  This program is licensed "as is" without any warranty of any
> - * kind, whether express or implied.
>    */
>   #ifndef __EHV_PIC_H__
>   #define __EHV_PIC_H__
> diff --git a/arch/powerpc/include/asm/kgdb.h b/arch/powerpc/include/asm/kgdb.h
> index ab5af235832d..efbf53da22f9 100644
> --- a/arch/powerpc/include/asm/kgdb.h
> +++ b/arch/powerpc/include/asm/kgdb.h
> @@ -1,3 +1,4 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
>   /*
>    * The PowerPC (32/64) specific defines / externs for KGDB.  Based on
>    * the previous 32bit and 64bit specific files, which had the following
> @@ -8,15 +9,12 @@
>    * PPC Mods (C) 2003 John Whitney (john.whitney@timesys.com)
>    * PPC Mods (C) 1998 Michael Tesch (tesch@cs.wisc.edu)
>    *
> - *
>    * Copyright (C) 1995 David S. Miller (davem@caip.rutgers.edu)
>    * Author: Tom Rini <trini@kernel.crashing.org>
>    *
> - * 2006 (c) MontaVista Software, Inc. This file is licensed under
> - * the terms of the GNU General Public License version 2. This program
> - * is licensed "as is" without any warranty of any kind, whether express
> - * or implied.
> + * 2006 (c) MontaVista Software, Inc.
>    */
> +
>   #ifdef __KERNEL__
>   #ifndef __POWERPC_KGDB_H__
>   #define __POWERPC_KGDB_H__
> diff --git a/arch/powerpc/include/asm/mpc52xx.h b/arch/powerpc/include/asm/mpc52xx.h
> index d7ffbd06797d..896e1e178403 100644
> --- a/arch/powerpc/include/asm/mpc52xx.h
> +++ b/arch/powerpc/include/asm/mpc52xx.h
> @@ -1,13 +1,10 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
>   /*
>    * Prototypes, etc. for the Freescale MPC52xx embedded cpu chips
>    * May need to be cleaned as the port goes on ...
>    *
>    * Copyright (C) 2004-2005 Sylvain Munaut <tnt@246tNt.com>
>    * Copyright (C) 2003 MontaVista, Software, Inc.
> - *
> - * This file is licensed under the terms of the GNU General Public License
> - * version 2. This program is licensed "as is" without any warranty of any
> - * kind, whether express or implied.
>    */
>   
>   #ifndef __ASM_POWERPC_MPC52xx_H__
> diff --git a/arch/powerpc/include/asm/mpc52xx_psc.h b/arch/powerpc/include/asm/mpc52xx_psc.h
> index ec995b289280..2753430d4195 100644
> --- a/arch/powerpc/include/asm/mpc52xx_psc.h
> +++ b/arch/powerpc/include/asm/mpc52xx_psc.h
> @@ -1,11 +1,9 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
>   /*
> - * include/asm-ppc/mpc52xx_psc.h
> - *
>    * Definitions of consts/structs to drive the Freescale MPC52xx OnChip
>    * PSCs. Theses are shared between multiple drivers since a PSC can be
>    * UART, AC97, IR, I2S, ... So this header is in asm-ppc.
>    *
> - *
>    * Maintainer : Sylvain Munaut <tnt@246tNt.com>
>    *
>    * Based/Extracted from some header of the 2.4 originally written by
> @@ -13,10 +11,6 @@
>    *
>    * Copyright (C) 2004 Sylvain Munaut <tnt@246tNt.com>
>    * Copyright (C) 2003 MontaVista, Software, Inc.
> - *
> - * This file is licensed under the terms of the GNU General Public License
> - * version 2. This program is licensed "as is" without any warranty of any
> - * kind, whether express or implied.
>    */
>   
>   #ifndef __ASM_MPC52xx_PSC_H__
> diff --git a/arch/powerpc/include/asm/rheap.h b/arch/powerpc/include/asm/rheap.h
> index 8e83703d6736..f4b64d46fd25 100644
> --- a/arch/powerpc/include/asm/rheap.h
> +++ b/arch/powerpc/include/asm/rheap.h
> @@ -1,14 +1,10 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
>   /*
> - * include/asm-ppc/rheap.h
> - *
>    * Header file for the implementation of a remote heap.
>    *
>    * Author: Pantelis Antoniou <panto@intracom.gr>
>    *
> - * 2004 (c) INTRACOM S.A. Greece. This file is licensed under
> - * the terms of the GNU General Public License version 2. This program
> - * is licensed "as is" without any warranty of any kind, whether express
> - * or implied.
> + * 2004 (c) INTRACOM S.A. Greece.
>    */
>   
>   #ifndef __ASM_PPC_RHEAP_H__
> diff --git a/arch/powerpc/lib/rheap.c b/arch/powerpc/lib/rheap.c
> index d6d72719801b..92a32a3528c8 100644
> --- a/arch/powerpc/lib/rheap.c
> +++ b/arch/powerpc/lib/rheap.c
> @@ -1,3 +1,4 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * A Remote Heap.  Remote means that we don't touch the memory that the
>    * heap points to. Normal heap implementations use the memory they manage
> @@ -7,11 +8,9 @@
>    *
>    * Author: Pantelis Antoniou <panto@intracom.gr>
>    *
> - * 2004 (c) INTRACOM S.A. Greece. This file is licensed under
> - * the terms of the GNU General Public License version 2. This program
> - * is licensed "as is" without any warranty of any kind, whether express
> - * or implied.
> + * 2004 (c) INTRACOM S.A. Greece.
>    */
> +
>   #include <linux/types.h>
>   #include <linux/errno.h>
>   #include <linux/kernel.h>


