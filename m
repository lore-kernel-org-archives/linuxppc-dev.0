Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7CE4606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 06:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWRCUyDd
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjXVc3pNCz2xlh;
	Mon, 07 Dec 2026 17:38:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796625512;
	cv=none; b=Zm5PLTeAQFLQnxbN0b9B1y/4b9Mq6rb9wHN0r9U6jQre0gzpWg4aZWd0rNtLH5Uzr0oQEl6OXZmJcWerS64KTaLit1tU+1mX/7bbfRBaVeU5YKVgQAskIhLUPYyjE4LLXn9NBQbzeKlaL48I8b2OBey7R6a1lK3L9LWzrRjcI7QCjL1ECqYUPdt2gQ9aJ6t45Zwm6s1EeVtjhKeIy3CLgj8b2stA8PV/nsVuhFya46OS/kUPjB1ypdeeBdBgbnHkGgwQDdfG4qVTA8aQW7E0xSkzOOb5tEcp5wQ4EGquLAXd+obSV++X7tnZlmTeVdoy2NFJ3gRI5dEwoV9LC/VVSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796625512; c=relaxed/relaxed;
	bh=jJFH5M89/8y+vfWRsGO8qHOqXAj13SLr9DQat3VkIxo=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=KV1k/UKepvfM6mOO7SmJ0/Pr7Z+WKFpQZM8Qs/oYPDXNh+vKxbXs2sQydU7/d9opKqwU8sigYzGqQ6v/cBGg35S3P3Cx1iKgh9m3VoYZzz+lsuqProPxdmlGxpOVzaPWm3+XM1VtYUfv8Vz3RcXd1G3FSFiQSMsfa5uVLKTferxSFJPkf2LuMjNQvSQJINsotUbh+2Nj5ft7bYmeA/GqzL//iDZsM0PpexvgynL2C/45oW4w5GCrcFKGwpQVwvDPt88Ia9u3TL8RYVnf7xDoDJiUwVW4VC4PYzSOW96yRexHAE/6fvjwEmgAEAXgIs0TtYo7BpxC3qLgUoQoskwhlA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWRCUyDd; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWRCUyDd;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjXVZ4r4Hz2xNC
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 17:38:30 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D59D760106;
	Mon,  7 Dec 2026 06:38:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56A2F1F00936;
	Mon,  7 Dec 2026 06:38:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796625507;
	bh=jJFH5M89/8y+vfWRsGO8qHOqXAj13SLr9DQat3VkIxo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jWRCUyDdDu8ctEIKxXE7THwMUX1iBnfqELreO0kLIsBQu5UekJ5IvFLNpj2+XbAnB
	 iBzXcKFM65NhGuFFF1FS/7puJcrEplsZI3KUP1DnquUQfMbQeIODSXRUyepzBHIzKX
	 2iQnDo/iIFrr77vzgM6cSffGA5OvX0ypceoN920Z1HikAHhPlMJn6Z/6rAk81UfhV6
	 zBNnvjYlpTrCvJ81/Ie27vDV4XYF/WTuoHpkTfHcpJmkkLbSw1f34y4dQf/+dUm+gb
	 u96MEz1crLyRW3EV1UQRRF7/VIM2GvboWAbB+BG2KgZ0Lf8BQ/vkhvhDc5CL5YObMI
	 4ExMKZ95GUleg==
Message-ID: <00785afe-c44c-4bf2-9730-620a220b072e@kernel.org>
Date: Mon, 7 Dec 2026 07:38:22 +0100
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
Subject: Re: [PATCH] powerpc: dts: replace GPLv2 license headers with
 SPDX-License-Identifier
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, devicetree@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>
References: <20261206211605.145412-1-enelsonmoore@gmail.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261206211605.145412-1-enelsonmoore@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 06/12/2026 à 22:15, Ethan Nelson-Moore a écrit :
> Many files in arch/powerpc/boot/dts contain GPLv2 boilerplate text in
> their header comments. Replace this text with SPDX-License-Identifier
> comments. Also take the opportunity to fix a few typos and formatting
> issues noticed while reviewing these changes.
> 
> These changes were largely scripted.

Licence changes must be copied to Thomas Gleixner <tglx@kernel.org> and 
Greg Kroah-Hartman <gregkh@linuxfoundation.org> and 
linux-spdx@vger.kernel.org

See https://elixir.bootlin.com/linux/v7.4-rc2/source/MAINTAINERS#L15351

> 
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
> ---
>   arch/powerpc/boot/dts/akebono.dts     |  5 +----
>   arch/powerpc/boot/dts/bamboo.dts      |  5 +----
>   arch/powerpc/boot/dts/canyonlands.dts |  5 +----
>   arch/powerpc/boot/dts/currituck.dts   |  5 +----
>   arch/powerpc/boot/dts/ebony.dts       |  5 +----
>   arch/powerpc/boot/dts/eiger.dts       |  5 +----
>   arch/powerpc/boot/dts/fsp2.dts        |  5 +----
>   arch/powerpc/boot/dts/glacier.dts     |  5 +----
>   arch/powerpc/boot/dts/holly.dts       |  5 +----
>   arch/powerpc/boot/dts/icon.dts        |  5 +----
>   arch/powerpc/boot/dts/iss4xx-mpic.dts |  5 +----
>   arch/powerpc/boot/dts/iss4xx.dts      |  5 +----
>   arch/powerpc/boot/dts/katmai.dts      |  5 +----
>   arch/powerpc/boot/dts/ksi8560.dts     |  7 ++-----
>   arch/powerpc/boot/dts/kuroboxHD.dts   | 11 +++--------
>   arch/powerpc/boot/dts/kuroboxHG.dts   | 11 +++--------
>   arch/powerpc/boot/dts/mvme5100.dts    |  5 +----
>   arch/powerpc/boot/dts/rainier.dts     |  6 +-----
>   arch/powerpc/boot/dts/redwood.dts     |  5 +----
>   arch/powerpc/boot/dts/sam440ep.dts    |  5 +----
>   arch/powerpc/boot/dts/sequoia.dts     |  6 +-----
>   arch/powerpc/boot/dts/storcenter.dts  |  5 +----
>   arch/powerpc/boot/dts/taishan.dts     |  5 +----
>   arch/powerpc/boot/dts/warp.dts        |  5 +----
>   arch/powerpc/boot/dts/yosemite.dts    |  5 +----
>   25 files changed, 30 insertions(+), 111 deletions(-)
> 
> diff --git a/arch/powerpc/boot/dts/akebono.dts b/arch/powerpc/boot/dts/akebono.dts
> index 343326c30380..38ac55764695 100644
> --- a/arch/powerpc/boot/dts/akebono.dts
> +++ b/arch/powerpc/boot/dts/akebono.dts
> @@ -1,12 +1,9 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Device Tree Source for IBM Embedded PPC 476 Platform
>    *
>    * Copyright © 2013 Tony Breeds IBM Corporation
>    * Copyright © 2013 Alistair Popple IBM Corporation
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.  This program is licensed "as is" without
> - * any warranty of any kind, whether express or implied.
>    */
>   
>   /dts-v1/;
> diff --git a/arch/powerpc/boot/dts/bamboo.dts b/arch/powerpc/boot/dts/bamboo.dts
> index b5861fa3836c..07e862cec5c2 100644
> --- a/arch/powerpc/boot/dts/bamboo.dts
> +++ b/arch/powerpc/boot/dts/bamboo.dts
> @@ -1,3 +1,4 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Device Tree Source for AMCC Bamboo
>    *
> @@ -5,10 +6,6 @@
>    * Josh Boyer <jwboyer@linux.vnet.ibm.com>
>    *
>    * FIXME: Draft only!
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.  This program is licensed "as is" without
> - * any warranty of any kind, whether express or implied.
>    */
>   
>   /dts-v1/;
> diff --git a/arch/powerpc/boot/dts/canyonlands.dts b/arch/powerpc/boot/dts/canyonlands.dts
> index 5db1bff6b23d..35c2df6fb62a 100644
> --- a/arch/powerpc/boot/dts/canyonlands.dts
> +++ b/arch/powerpc/boot/dts/canyonlands.dts
> @@ -1,11 +1,8 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Device Tree Source for AMCC Canyonlands (460EX)
>    *
>    * Copyright 2008-2009 DENX Software Engineering, Stefan Roese <sr@denx.de>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.  This program is licensed "as is" without
> - * any warranty of any kind, whether express or implied.
>    */
>   
>   /dts-v1/;
> diff --git a/arch/powerpc/boot/dts/currituck.dts b/arch/powerpc/boot/dts/currituck.dts
> index aea8af810106..956a89153798 100644
> --- a/arch/powerpc/boot/dts/currituck.dts
> +++ b/arch/powerpc/boot/dts/currituck.dts
> @@ -1,11 +1,8 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Device Tree Source for IBM Embedded PPC 476 Platform
>    *
>    * Copyright © 2011 Tony Breeds IBM Corporation
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.  This program is licensed "as is" without
> - * any warranty of any kind, whether express or implied.
>    */
>   
>   /dts-v1/;
> diff --git a/arch/powerpc/boot/dts/ebony.dts b/arch/powerpc/boot/dts/ebony.dts
> index 5d11e6ea7405..c7cf1ff7cbf9 100644
> --- a/arch/powerpc/boot/dts/ebony.dts
> +++ b/arch/powerpc/boot/dts/ebony.dts
> @@ -1,3 +1,4 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Device Tree Source for IBM Ebony
>    *
> @@ -5,10 +6,6 @@
>    * Josh Boyer <jwboyer@linux.vnet.ibm.com>, David Gibson <dwg@au1.ibm.com>
>    *
>    * FIXME: Draft only!
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.  This program is licensed "as is" without
> - * any warranty of any kind, whether express or implied.
>    */
>   
>   /dts-v1/;
> diff --git a/arch/powerpc/boot/dts/eiger.dts b/arch/powerpc/boot/dts/eiger.dts
> index 7a1231d9d6f0..bba12f7a95d1 100644
> --- a/arch/powerpc/boot/dts/eiger.dts
> +++ b/arch/powerpc/boot/dts/eiger.dts
> @@ -1,11 +1,8 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Device Tree Source for AMCC (AppliedMicro) Eiger(460SX)
>    *
>    * Copyright 2009 AMCC (AppliedMicro) <ttnguyen@amcc.com>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.  This program is licensed "as is" without
> - * any warranty of any kind, whether express or implied.
>    */
>   
>   /dts-v1/;
> diff --git a/arch/powerpc/boot/dts/fsp2.dts b/arch/powerpc/boot/dts/fsp2.dts
> index 9311b86b1bd9..44fb76b68577 100644
> --- a/arch/powerpc/boot/dts/fsp2.dts
> +++ b/arch/powerpc/boot/dts/fsp2.dts
> @@ -1,11 +1,8 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Device Tree Source for FSP2
>    *
>    * Copyright 2010,2012 IBM Corp.
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.  This program is licensed "as is" without
> - * any warranty of any kind, whether express or implied.
>    */
>   
>   
> diff --git a/arch/powerpc/boot/dts/glacier.dts b/arch/powerpc/boot/dts/glacier.dts
> index e84ff1afb58c..9c80e3bfea31 100644
> --- a/arch/powerpc/boot/dts/glacier.dts
> +++ b/arch/powerpc/boot/dts/glacier.dts
> @@ -1,11 +1,8 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Device Tree Source for AMCC Glacier (460GT)
>    *
>    * Copyright 2008-2010 DENX Software Engineering, Stefan Roese <sr@denx.de>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.  This program is licensed "as is" without
> - * any warranty of any kind, whether express or implied.
>    */
>   
>   /dts-v1/;
> diff --git a/arch/powerpc/boot/dts/holly.dts b/arch/powerpc/boot/dts/holly.dts
> index 02bd304c7d38..173bbd7bf22e 100644
> --- a/arch/powerpc/boot/dts/holly.dts
> +++ b/arch/powerpc/boot/dts/holly.dts
> @@ -1,13 +1,10 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Device Tree Source for IBM Holly (PPC 750CL with TSI controller)
>    * Copyright 2007, IBM Corporation
>    *
>    * Stephen Winiecki <stevewin@us.ibm.com>
>    * Josh Boyer <jwboyer@linux.vnet.ibm.com>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.  This program is licensed "as is" without
> - * any warranty of any kind, whether express or implied.
>    */
>   
>   /dts-v1/;
> diff --git a/arch/powerpc/boot/dts/icon.dts b/arch/powerpc/boot/dts/icon.dts
> index 4fd7a4fbb4fb..9fc54eaa07f6 100644
> --- a/arch/powerpc/boot/dts/icon.dts
> +++ b/arch/powerpc/boot/dts/icon.dts
> @@ -1,11 +1,8 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Device Tree Source for Mosaix Technologies, Inc. ICON board
>    *
>    * Copyright 2010 DENX Software Engineering, Stefan Roese <sr@denx.de>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.  This program is licensed "as is" without
> - * any warranty of any kind, whether express or implied.
>    */
>   
>   /dts-v1/;
> diff --git a/arch/powerpc/boot/dts/iss4xx-mpic.dts b/arch/powerpc/boot/dts/iss4xx-mpic.dts
> index c9f90f1a9c8e..e90f1cb6d023 100644
> --- a/arch/powerpc/boot/dts/iss4xx-mpic.dts
> +++ b/arch/powerpc/boot/dts/iss4xx-mpic.dts
> @@ -1,3 +1,4 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Device Tree Source for IBM Embedded PPC 476 Platform
>    *
> @@ -6,10 +7,6 @@
>    * Based on earlier code:
>    *     Copyright (c) 2006, 2007 IBM Corp.
>    *     Josh Boyer <jwboyer@linux.vnet.ibm.com>, David Gibson <dwg@au1.ibm.com>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.  This program is licensed "as is" without
> - * any warranty of any kind, whether express or implied.
>    */
>   
>   /dts-v1/;
> diff --git a/arch/powerpc/boot/dts/iss4xx.dts b/arch/powerpc/boot/dts/iss4xx.dts
> index 5533aff25e41..8ffa83fd1185 100644
> --- a/arch/powerpc/boot/dts/iss4xx.dts
> +++ b/arch/powerpc/boot/dts/iss4xx.dts
> @@ -1,3 +1,4 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Device Tree Source for IBM Embedded PPC 476 Platform
>    *
> @@ -6,10 +7,6 @@
>    * Based on earlier code:
>    *    Copyright (c) 2006, 2007 IBM Corp.
>    *    Josh Boyer <jwboyer@linux.vnet.ibm.com>, David Gibson <dwg@au1.ibm.com>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.  This program is licensed "as is" without
> - * any warranty of any kind, whether express or implied.
>    */
>   
>   /dts-v1/;
> diff --git a/arch/powerpc/boot/dts/katmai.dts b/arch/powerpc/boot/dts/katmai.dts
> index 4262b2bbd6de..e001936e56b6 100644
> --- a/arch/powerpc/boot/dts/katmai.dts
> +++ b/arch/powerpc/boot/dts/katmai.dts
> @@ -1,3 +1,4 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Device Tree Source for AMCC Katmai eval board
>    *
> @@ -6,10 +7,6 @@
>    *
>    * Copyright (c) 2006, 2007 IBM Corp.
>    * Josh Boyer <jwboyer@linux.vnet.ibm.com>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.  This program is licensed "as is" without
> - * any warranty of any kind, whether express or implied.
>    */
>   
>   /dts-v1/;
> diff --git a/arch/powerpc/boot/dts/ksi8560.dts b/arch/powerpc/boot/dts/ksi8560.dts
> index 37a7eb576d02..64fc8c88aaed 100644
> --- a/arch/powerpc/boot/dts/ksi8560.dts
> +++ b/arch/powerpc/boot/dts/ksi8560.dts
> @@ -1,3 +1,4 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Device Tree Source for Emerson KSI8560
>    *
> @@ -5,11 +6,7 @@
>    *
>    * Based on mpc8560ads.dts
>    *
> - * 2008 (c) MontaVista, Software, Inc.  This file is licensed under
> - * the terms of the GNU General Public License version 2.  This program
> - * is licensed "as is" without any warranty of any kind, whether express
> - * or implied.
> - *
> + * 2008 (c) MontaVista, Software, Inc.
>    */
>   
>   /dts-v1/;
> diff --git a/arch/powerpc/boot/dts/kuroboxHD.dts b/arch/powerpc/boot/dts/kuroboxHD.dts
> index 0a4545159e80..3a4115cddd1f 100644
> --- a/arch/powerpc/boot/dts/kuroboxHD.dts
> +++ b/arch/powerpc/boot/dts/kuroboxHD.dts
> @@ -1,5 +1,6 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
> - * Device Tree Souce for Buffalo KuroboxHD
> + * Device Tree Source for Buffalo KuroboxHD
>    *
>    * Choose CONFIG_LINKSTATION to build a kernel for KuroboxHD, or use
>    * the default configuration linkstation_defconfig.
> @@ -9,13 +10,7 @@
>    * 2006 (c) G. Liakhovetski <g.liakhovetski@gmx.de>
>    * Copyright 2008 Freescale Semiconductor, Inc.
>    *
> - * This file is licensed under
> - * the terms of the GNU General Public License version 2.  This program
> - * is licensed "as is" without any warranty of any kind, whether express
> - * or implied.
> -
> -XXXX add flash parts, rtc, ??
> -
> + * XXXX add flash parts, rtc, ??
>    */
>   
>   /dts-v1/;
> diff --git a/arch/powerpc/boot/dts/kuroboxHG.dts b/arch/powerpc/boot/dts/kuroboxHG.dts
> index 0e758b347cdb..068cb6288d07 100644
> --- a/arch/powerpc/boot/dts/kuroboxHG.dts
> +++ b/arch/powerpc/boot/dts/kuroboxHG.dts
> @@ -1,5 +1,6 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
> - * Device Tree Souce for Buffalo KuroboxHG
> + * Device Tree Source for Buffalo KuroboxHG
>    *
>    * Choose CONFIG_LINKSTATION to build a kernel for KuroboxHG, or use
>    * the default configuration linkstation_defconfig.
> @@ -9,13 +10,7 @@
>    * 2006 (c) G. Liakhovetski <g.liakhovetski@gmx.de>
>    * Copyright 2008 Freescale Semiconductor, Inc.
>    *
> - * This file is licensed under
> - * the terms of the GNU General Public License version 2.  This program
> - * is licensed "as is" without any warranty of any kind, whether express
> - * or implied.
> -
> -XXXX add flash parts, rtc, ??
> -
> + * XXXX add flash parts, rtc, ??
>    */
>   
>   /dts-v1/;
> diff --git a/arch/powerpc/boot/dts/mvme5100.dts b/arch/powerpc/boot/dts/mvme5100.dts
> index a7eb6d25903d..4842a9830f7f 100644
> --- a/arch/powerpc/boot/dts/mvme5100.dts
> +++ b/arch/powerpc/boot/dts/mvme5100.dts
> @@ -1,11 +1,8 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Device Tree Source for Motorola/Emerson MVME5100.
>    *
>    * Copyright 2013 CSC Australia Pty. Ltd.
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.  This program is licensed "as is" without
> - * any warranty of any kind, whether express or implied.
>    */
>   
>   /dts-v1/;
> diff --git a/arch/powerpc/boot/dts/rainier.dts b/arch/powerpc/boot/dts/rainier.dts
> index e59829cff556..bc1df62b81f2 100644
> --- a/arch/powerpc/boot/dts/rainier.dts
> +++ b/arch/powerpc/boot/dts/rainier.dts
> @@ -1,3 +1,4 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Device Tree Source for AMCC Rainier
>    *
> @@ -5,11 +6,6 @@
>    * Copyright (c) 2007 MontaVista Software, Inc.
>    *
>    * FIXME: Draft only!
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.  This program is licensed "as is" without
> - * any warranty of any kind, whether express or implied.
> - *
>    */
>   
>   /dts-v1/;
> diff --git a/arch/powerpc/boot/dts/redwood.dts b/arch/powerpc/boot/dts/redwood.dts
> index 3c849e23e5f3..0c7264e377ab 100644
> --- a/arch/powerpc/boot/dts/redwood.dts
> +++ b/arch/powerpc/boot/dts/redwood.dts
> @@ -1,11 +1,8 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Device Tree Source for AMCC Redwood(460SX)
>    *
>    * Copyright 2008 AMCC <tmarri@amcc.com>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.  This program is licensed "as is" without
> - * any warranty of any kind, whether express or implied.
>    */
>   
>   /dts-v1/;
> diff --git a/arch/powerpc/boot/dts/sam440ep.dts b/arch/powerpc/boot/dts/sam440ep.dts
> index 7d15f18e1180..69f5cfdadd4a 100644
> --- a/arch/powerpc/boot/dts/sam440ep.dts
> +++ b/arch/powerpc/boot/dts/sam440ep.dts
> @@ -1,3 +1,4 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Device Tree Source for ACube Sam440ep  based off bamboo.dts code
>    * original copyrights below
> @@ -7,10 +8,6 @@
>    *
>    * Modified from bamboo.dts for sam440ep:
>    * Copyright 2008 Giuseppe Coviello <gicoviello@gmail.com>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.  This program is licensed "as is" without
> - * any warranty of any kind, whether express or implied.
>    */
>   
>   /dts-v1/;
> diff --git a/arch/powerpc/boot/dts/sequoia.dts b/arch/powerpc/boot/dts/sequoia.dts
> index 60d211da9593..230bfedb62ed 100644
> --- a/arch/powerpc/boot/dts/sequoia.dts
> +++ b/arch/powerpc/boot/dts/sequoia.dts
> @@ -1,3 +1,4 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Device Tree Source for AMCC Sequoia
>    *
> @@ -5,11 +6,6 @@
>    * Copyright (c) 2006, 2007 IBM Corp.
>    *
>    * FIXME: Draft only!
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.  This program is licensed "as is" without
> - * any warranty of any kind, whether express or implied.
> - *
>    */
>   
>   /dts-v1/;
> diff --git a/arch/powerpc/boot/dts/storcenter.dts b/arch/powerpc/boot/dts/storcenter.dts
> index 99f6f544dc5f..0e279b74b9ce 100644
> --- a/arch/powerpc/boot/dts/storcenter.dts
> +++ b/arch/powerpc/boot/dts/storcenter.dts
> @@ -1,3 +1,4 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Device Tree Source for IOMEGA StorCenter
>    *
> @@ -5,10 +6,6 @@
>    * Copyright 2007 Jon Loeliger
>    *
>    * Based on the Kurobox DTS by G. Liakhovetski <g.liakhovetski@gmx.de>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.  This program is licensed "as is" without any
> - * warranty of any kind, whether express or implied.
>    */
>   
>   /dts-v1/;
> diff --git a/arch/powerpc/boot/dts/taishan.dts b/arch/powerpc/boot/dts/taishan.dts
> index 803f1bff7fa8..69c00e6ff254 100644
> --- a/arch/powerpc/boot/dts/taishan.dts
> +++ b/arch/powerpc/boot/dts/taishan.dts
> @@ -1,13 +1,10 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Device Tree Source for IBM/AMCC Taishan
>    *
>    * Copyright 2007 IBM Corp.
>    * Hugh Blemings <hugh@au.ibm.com> based off code by
>    * Josh Boyer <jwboyer@linux.vnet.ibm.com>, David Gibson <dwg@au1.ibm.com>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.  This program is licensed "as is" without
> - * any warranty of any kind, whether express or implied.
>    */
>   
>   /dts-v1/;
> diff --git a/arch/powerpc/boot/dts/warp.dts b/arch/powerpc/boot/dts/warp.dts
> index aa62d08e97c2..72f383921b86 100644
> --- a/arch/powerpc/boot/dts/warp.dts
> +++ b/arch/powerpc/boot/dts/warp.dts
> @@ -1,12 +1,9 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Device Tree Source for PIKA Warp
>    *
>    * Copyright (c) 2008-2009 PIKA Technologies
>    *   Sean MacLennan <smaclennan@pikatech.com>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.  This program is licensed "as is" without
> - * any warranty of any kind, whether express or implied.
>    */
>   
>   /dts-v1/;
> diff --git a/arch/powerpc/boot/dts/yosemite.dts b/arch/powerpc/boot/dts/yosemite.dts
> index 56508785ce13..ecd7b0dc085c 100644
> --- a/arch/powerpc/boot/dts/yosemite.dts
> +++ b/arch/powerpc/boot/dts/yosemite.dts
> @@ -1,12 +1,9 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Device Tree Source for AMCC Yosemite
>    *
>    * Copyright 2008 IBM Corp.
>    * Josh Boyer <jwboyer@linux.vnet.ibm.com>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2.  This program is licensed "as is" without
> - * any warranty of any kind, whether express or implied.
>    */
>   
>   /dts-v1/;


