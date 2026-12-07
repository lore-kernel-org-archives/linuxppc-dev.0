Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4103E606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 06:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8XdE/Zb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjXW574hBz2xlh;
	Mon, 07 Dec 2026 17:38:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796625537;
	cv=none; b=X1Iy36PVwYqWtOHWAKh3DezA6yjgF5vYDQlRe8hR4xPunmffOOMP4/5prcUm/xF6jO+l9f9Ip1Litms0DK5HX2rTOqpRKFDOo6XaAZZydFAZeZYGiJZtQZ1XGLfguun/wMCmrJAu3f31iBmqMdU29pip7eOzvjHfSkx+TVFd8G79K8LDGKPhPiRuwPHMySixIKs2MjYGirAiq/a6IkvzbdKW2S2GB0rFczf/DWbYmHvd3IO4CKVNKQGfyfR7TYnX0dlCa3ypm/AJ5EKIYT2XKFLSC+RhKSkG8fo0HiklrTygMOPVkUIe8g05iD9i+gCil/b/f+c1Xx7j7elyTaDH1g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796625537; c=relaxed/relaxed;
	bh=gBquT+0UlZcOkW04SI93IF7nogClG0hU0kbOrlqQqz8=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=fhoEhfz5CP0w/QXrBPS00nNvnFA+NaIvbqtkmo3oIswcjlBj6XKzSR/AiULf4vR+udhDlXYTKvr4gCF8dGz93eyjr9gJkIA+xVcZxWzF7KkXbj9IdwLJzEF9FiySJsruf6QRY4g1vsWGpqtg3qjtEzXqHTNWKaSKRJ4qxGhmkHs1fkz6RjxvGJvMvUUvehGhtSoG2sbQhftWIxXGm1Fr/XLMipLd0IToH7yh9SCAf7OGCB3HQPOtbnnhLDWpZwujT8tUA8SfMnt6TfWXr2MVi3U90WfecLNVkBFbBL9qEQgu9UEDrwudln7XMfFgiKk7AZZNsMHVBUkBbbjoF4TCFg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8XdE/Zb; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8XdE/Zb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=chleroy@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjXW50Dl2z2xNC
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 17:38:57 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B2BBB44326;
	Mon,  7 Dec 2026 06:38:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63C6B1F00A10;
	Mon,  7 Dec 2026 06:38:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796625534;
	bh=gBquT+0UlZcOkW04SI93IF7nogClG0hU0kbOrlqQqz8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=l8XdE/Zb5U+6wwaI1apXJ4cw3c3AyfUFQRl+IrRRereflwturOO9mvRcvzvXANlpp
	 nRyyBFk81J19ub1r/VQ0Aks2H2C3L8d445b5YPFdIx+1u5WBu0oKnXUwjkRpCJAuvf
	 GGckiYXGafrSo0wpQUgoQIYtW6/HmVwRKS1m8eEtdApSMVj7Lp0z/JOrCo7WJl91/A
	 jSGVM7uPgmKGLgafP0eAPj6WA4SKmbEu9utp00aprb9f97/cWPC1Ig9esk9SqIeaQu
	 PUBKJgIeQx84jbMlnudq1LK6MDvyPhkP4H7B2Rf86G/vvmidHDnq2DY82NNuQ3lqo1
	 rZei4/iik9HOQ==
Message-ID: <320cf395-0c2f-4d0f-a0da-b81a0fbc14ec@kernel.org>
Date: Mon, 7 Dec 2026 07:38:50 +0100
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
Subject: Re: [PATCH] powerpc: platforms: replace GPLv2 license headers with
 SPDX-License-Identifier
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org
Cc: Anatolij Gustschin <agust@denx.de>,
 Madhavan Srinivasan <maddy@linux.ibm.com>, Scott Wood <oss@buserror.net>
References: <20261206213532.181433-1-enelsonmoore@gmail.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <20261206213532.181433-1-enelsonmoore@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 06/12/2026 à 22:35, Ethan Nelson-Moore a écrit :
> Many files in arch/powerpc/platforms contain GPLv2 boilerplate text in
> their header comments. Replace this text with SPDX-License-Identifier
> comments. Also take the opportunity to fix a few formatting issues
> noticed while reviewing these changes, and remove the file path from
> the header of one file, which is bad form.
> 
> These changes were largely scripted.
> 

Licence changes must be copied to Thomas Gleixner <tglx@kernel.org> and 
Greg Kroah-Hartman <gregkh@linuxfoundation.org> and 
linux-spdx@vger.kernel.org

See https://elixir.bootlin.com/linux/v7.4-rc2/source/MAINTAINERS#L15351

> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
> ---
>   arch/powerpc/platforms/52xx/efika.c              | 5 +----
>   arch/powerpc/platforms/52xx/mpc52xx_common.c     | 7 +------
>   arch/powerpc/platforms/52xx/mpc52xx_pci.c        | 5 +----
>   arch/powerpc/platforms/52xx/mpc52xx_pic.c        | 7 +------
>   arch/powerpc/platforms/85xx/ksi8560.c            | 7 ++-----
>   arch/powerpc/platforms/85xx/p1022_ds.c           | 5 +----
>   arch/powerpc/platforms/85xx/p1022_rdk.c          | 5 +----
>   arch/powerpc/platforms/8xx/ep88xc.c              | 5 +----
>   arch/powerpc/platforms/8xx/mpc86xads.h           | 5 ++---
>   arch/powerpc/platforms/8xx/mpc86xads_setup.c     | 8 ++------
>   arch/powerpc/platforms/8xx/mpc885ads.h           | 5 ++---
>   arch/powerpc/platforms/8xx/mpc885ads_setup.c     | 5 +----
>   arch/powerpc/platforms/8xx/mpc8xx.h              | 5 +----
>   arch/powerpc/platforms/8xx/tqm8xx_setup.c        | 5 +----
>   arch/powerpc/platforms/embedded6xx/linkstation.c | 5 +----
>   arch/powerpc/platforms/embedded6xx/ls_uart.c     | 6 ++----
>   arch/powerpc/platforms/embedded6xx/mpc10x.h      | 7 +++----
>   arch/powerpc/platforms/embedded6xx/storcenter.c  | 5 +----
>   18 files changed, 25 insertions(+), 77 deletions(-)
> 
> diff --git a/arch/powerpc/platforms/52xx/efika.c b/arch/powerpc/platforms/52xx/efika.c
> index a7172f9ebaad..9494b7801c61 100644
> --- a/arch/powerpc/platforms/52xx/efika.c
> +++ b/arch/powerpc/platforms/52xx/efika.c
> @@ -1,12 +1,9 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Efika 5K2 platform code
>    * Some code really inspired from the lite5200b platform.
>    *
>    * Copyright (C) 2006 bplan GmbH
> - *
> - * This file is licensed under the terms of the GNU General Public License
> - * version 2. This program is licensed "as is" without any warranty of any
> - * kind, whether express or implied.
>    */
>   
>   #include <linux/init.h>
> diff --git a/arch/powerpc/platforms/52xx/mpc52xx_common.c b/arch/powerpc/platforms/52xx/mpc52xx_common.c
> index 253421ffb4e5..7844e91c70e6 100644
> --- a/arch/powerpc/platforms/52xx/mpc52xx_common.c
> +++ b/arch/powerpc/platforms/52xx/mpc52xx_common.c
> @@ -1,13 +1,8 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
> - *
>    * Utility functions for the Freescale MPC52xx.
>    *
>    * Copyright (C) 2006 Sylvain Munaut <tnt@246tNt.com>
> - *
> - * This file is licensed under the terms of the GNU General Public License
> - * version 2. This program is licensed "as is" without any warranty of any
> - * kind, whether express or implied.
> - *
>    */
>   
>   #undef DEBUG
> diff --git a/arch/powerpc/platforms/52xx/mpc52xx_pci.c b/arch/powerpc/platforms/52xx/mpc52xx_pci.c
> index 0ca4401ba781..c4cdb0fc594c 100644
> --- a/arch/powerpc/platforms/52xx/mpc52xx_pci.c
> +++ b/arch/powerpc/platforms/52xx/mpc52xx_pci.c
> @@ -1,13 +1,10 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * PCI code for the Freescale MPC52xx embedded CPU.
>    *
>    * Copyright (C) 2006 Secret Lab Technologies Ltd.
>    *                        Grant Likely <grant.likely@secretlab.ca>
>    * Copyright (C) 2004 Sylvain Munaut <tnt@246tNt.com>
> - *
> - * This file is licensed under the terms of the GNU General Public License
> - * version 2. This program is licensed "as is" without any warranty of any
> - * kind, whether express or implied.
>    */
>   
>   #undef DEBUG
> diff --git a/arch/powerpc/platforms/52xx/mpc52xx_pic.c b/arch/powerpc/platforms/52xx/mpc52xx_pic.c
> index eb6a4e745c08..f81d8ef77d8b 100644
> --- a/arch/powerpc/platforms/52xx/mpc52xx_pic.c
> +++ b/arch/powerpc/platforms/52xx/mpc52xx_pic.c
> @@ -1,5 +1,5 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
> - *
>    * Programmable Interrupt Controller functions for the Freescale MPC52xx.
>    *
>    * Copyright (C) 2008 Secret Lab Technologies Ltd.
> @@ -9,11 +9,6 @@
>    *
>    * Based on the code from the 2.4 kernel by
>    * Dale Farnsworth <dfarnsworth@mvista.com> and Kent Borg.
> - *
> - * This file is licensed under the terms of the GNU General Public License
> - * version 2. This program is licensed "as is" without any warranty of any
> - * kind, whether express or implied.
> - *
>    */
>   
>   /*
> diff --git a/arch/powerpc/platforms/85xx/ksi8560.c b/arch/powerpc/platforms/85xx/ksi8560.c
> index 1b6326a4b0f2..58dd8fe88194 100644
> --- a/arch/powerpc/platforms/85xx/ksi8560.c
> +++ b/arch/powerpc/platforms/85xx/ksi8560.c
> @@ -1,3 +1,4 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Board setup routines for the Emerson KSI8560
>    *
> @@ -5,11 +6,7 @@
>    *
>    * Based on mpc85xx_ads.c maintained by Kumar Gala
>    *
> - * 2008 (c) MontaVista, Software, Inc.  This file is licensed under
> - * the terms of the GNU General Public License version 2.  This program
> - * is licensed "as is" without any warranty of any kind, whether express
> - * or implied.
> - *
> + * 2008 (c) MontaVista, Software, Inc.
>    */
>   
>   #include <linux/stddef.h>
> diff --git a/arch/powerpc/platforms/85xx/p1022_ds.c b/arch/powerpc/platforms/85xx/p1022_ds.c
> index adc3a2ee1415..0cb3450d315b 100644
> --- a/arch/powerpc/platforms/85xx/p1022_ds.c
> +++ b/arch/powerpc/platforms/85xx/p1022_ds.c
> @@ -1,3 +1,4 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * P1022DS board specific routines
>    *
> @@ -10,10 +11,6 @@
>    * This file is taken from the Freescale P1022DS BSP, with modifications:
>    * 2) No AMP support
>    * 3) No PCI endpoint support
> - *
> - * This file is licensed under the terms of the GNU General Public License
> - * version 2.  This program is licensed "as is" without any warranty of any
> - * kind, whether express or implied.
>    */
>   
>   #include <linux/fsl/guts.h>
> diff --git a/arch/powerpc/platforms/85xx/p1022_rdk.c b/arch/powerpc/platforms/85xx/p1022_rdk.c
> index 6198299d95b1..135df86af54f 100644
> --- a/arch/powerpc/platforms/85xx/p1022_rdk.c
> +++ b/arch/powerpc/platforms/85xx/p1022_rdk.c
> @@ -1,3 +1,4 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * P1022 RDK board specific routines
>    *
> @@ -6,10 +7,6 @@
>    * Author: Timur Tabi <timur@freescale.com>
>    *
>    * Based on p1022_ds.c
> - *
> - * This file is licensed under the terms of the GNU General Public License
> - * version 2.  This program is licensed "as is" without any warranty of any
> - * kind, whether express or implied.
>    */
>   
>   #include <linux/fsl/guts.h>
> diff --git a/arch/powerpc/platforms/8xx/ep88xc.c b/arch/powerpc/platforms/8xx/ep88xc.c
> index fc276a29d67f..d91c66bd1259 100644
> --- a/arch/powerpc/platforms/8xx/ep88xc.c
> +++ b/arch/powerpc/platforms/8xx/ep88xc.c
> @@ -1,12 +1,9 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Platform setup for the Embedded Planet EP88xC board
>    *
>    * Author: Scott Wood <scottwood@freescale.com>
>    * Copyright 2007 Freescale Semiconductor, Inc.
> - *
> - * This file is licensed under the terms of the GNU General Public License
> - * version 2. This program is licensed "as is" without any warranty of any
> - * kind, whether express or implied.
>    */
>   
>   #include <linux/init.h>
> diff --git a/arch/powerpc/platforms/8xx/mpc86xads.h b/arch/powerpc/platforms/8xx/mpc86xads.h
> index 17b1fe75e0b2..81fc6395f167 100644
> --- a/arch/powerpc/platforms/8xx/mpc86xads.h
> +++ b/arch/powerpc/platforms/8xx/mpc86xads.h
> @@ -1,3 +1,4 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
>   /*
>    * A collection of structures, addresses, and values associated with
>    * the Freescale MPC86xADS board.
> @@ -6,9 +7,7 @@
>    * Author: MontaVista Software, Inc.
>    *         source@mvista.com
>    *
> - * 2005 (c) MontaVista Software, Inc.  This file is licensed under the
> - * terms of the GNU General Public License version 2.  This program is licensed
> - * "as is" without any warranty of any kind, whether express or implied.
> + * 2005 (c) MontaVista Software, Inc.
>    */
>   
>   #ifdef __KERNEL__
> diff --git a/arch/powerpc/platforms/8xx/mpc86xads_setup.c b/arch/powerpc/platforms/8xx/mpc86xads_setup.c
> index e4192c0a3c0c..b54c8f458c05 100644
> --- a/arch/powerpc/platforms/8xx/mpc86xads_setup.c
> +++ b/arch/powerpc/platforms/8xx/mpc86xads_setup.c
> @@ -1,5 +1,5 @@
> -/*arch/powerpc/platforms/8xx/mpc86xads_setup.c
> - *
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
>    * Platform setup for the Freescale mpc86xads board
>    *
>    * Vitaly Bordug <vbordug@ru.mvista.com>
> @@ -8,10 +8,6 @@
>    *
>    * Heavily modified by Scott Wood <scottwood@freescale.com>
>    * Copyright 2007 Freescale Semiconductor, Inc.
> - *
> - * This file is licensed under the terms of the GNU General Public License
> - * version 2. This program is licensed "as is" without any warranty of any
> - * kind, whether express or implied.
>    */
>   
>   #include <linux/init.h>
> diff --git a/arch/powerpc/platforms/8xx/mpc885ads.h b/arch/powerpc/platforms/8xx/mpc885ads.h
> index 19412f76fa3b..fdc2003ad810 100644
> --- a/arch/powerpc/platforms/8xx/mpc885ads.h
> +++ b/arch/powerpc/platforms/8xx/mpc885ads.h
> @@ -1,3 +1,4 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
>   /*
>    * A collection of structures, addresses, and values associated with
>    * the Freescale MPC885ADS board.
> @@ -6,9 +7,7 @@
>    * Author: MontaVista Software, Inc.
>    *         source@mvista.com
>    *
> - * 2005 (c) MontaVista Software, Inc.  This file is licensed under the
> - * terms of the GNU General Public License version 2.  This program is licensed
> - * "as is" without any warranty of any kind, whether express or implied.
> + * 2005 (c) MontaVista Software, Inc.
>    */
>   
>   #ifdef __KERNEL__
> diff --git a/arch/powerpc/platforms/8xx/mpc885ads_setup.c b/arch/powerpc/platforms/8xx/mpc885ads_setup.c
> index 2d899be746eb..cdfd6325800a 100644
> --- a/arch/powerpc/platforms/8xx/mpc885ads_setup.c
> +++ b/arch/powerpc/platforms/8xx/mpc885ads_setup.c
> @@ -1,3 +1,4 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Platform setup for the Freescale mpc885ads board
>    *
> @@ -7,10 +8,6 @@
>    *
>    * Heavily modified by Scott Wood <scottwood@freescale.com>
>    * Copyright 2007 Freescale Semiconductor, Inc.
> - *
> - * This file is licensed under the terms of the GNU General Public License
> - * version 2. This program is licensed "as is" without any warranty of any
> - * kind, whether express or implied.
>    */
>   
>   #include <linux/init.h>
> diff --git a/arch/powerpc/platforms/8xx/mpc8xx.h b/arch/powerpc/platforms/8xx/mpc8xx.h
> index 79fae3324866..2d8f246db9b2 100644
> --- a/arch/powerpc/platforms/8xx/mpc8xx.h
> +++ b/arch/powerpc/platforms/8xx/mpc8xx.h
> @@ -1,12 +1,9 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
>   /*
>    * Prototypes, etc. for the Freescale MPC8xx embedded cpu chips
>    * May need to be cleaned as the port goes on ...
>    *
>    * Copyright (C) 2008 Jochen Friedrich <jochen@scram.de>
> - *
> - * This file is licensed under the terms of the GNU General Public License
> - * version 2. This program is licensed "as is" without any warranty of any
> - * kind, whether express or implied.
>    */
>   #ifndef __MPC8xx_H
>   #define __MPC8xx_H
> diff --git a/arch/powerpc/platforms/8xx/tqm8xx_setup.c b/arch/powerpc/platforms/8xx/tqm8xx_setup.c
> index d97a7910c594..a86e0a12f2cb 100644
> --- a/arch/powerpc/platforms/8xx/tqm8xx_setup.c
> +++ b/arch/powerpc/platforms/8xx/tqm8xx_setup.c
> @@ -1,3 +1,4 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Platform setup for the MPC8xx based boards from TQM.
>    *
> @@ -11,10 +12,6 @@
>    *
>    * Heavily modified by Scott Wood <scottwood@freescale.com>
>    * Copyright 2007 Freescale Semiconductor, Inc.
> - *
> - * This file is licensed under the terms of the GNU General Public License
> - * version 2. This program is licensed "as is" without any warranty of any
> - * kind, whether express or implied.
>    */
>   
>   #include <linux/init.h>
> diff --git a/arch/powerpc/platforms/embedded6xx/linkstation.c b/arch/powerpc/platforms/embedded6xx/linkstation.c
> index 4012f206ec63..f56eb5066ee6 100644
> --- a/arch/powerpc/platforms/embedded6xx/linkstation.c
> +++ b/arch/powerpc/platforms/embedded6xx/linkstation.c
> @@ -1,13 +1,10 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Board setup routines for the Buffalo Linkstation / Kurobox Platform.
>    *
>    * Copyright (C) 2006 G. Liakhovetski (g.liakhovetski@gmx.de)
>    *
>    * Based on sandpoint.c by Mark A. Greer
> - *
> - * This file is licensed under the terms of the GNU General Public License
> - * version 2.  This program is licensed "as is" without any warranty of
> - * any kind, whether express or implied.
>    */
>   
>   #include <linux/kernel.h>
> diff --git a/arch/powerpc/platforms/embedded6xx/ls_uart.c b/arch/powerpc/platforms/embedded6xx/ls_uart.c
> index 6c1dbf8ae718..db6ec3add396 100644
> --- a/arch/powerpc/platforms/embedded6xx/ls_uart.c
> +++ b/arch/powerpc/platforms/embedded6xx/ls_uart.c
> @@ -1,14 +1,12 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * AVR power-management chip interface for the Buffalo Linkstation /
>    * Kurobox Platform.
>    *
>    * Author: 2006 (c) G. Liakhovetski
>    *	 g.liakhovetski@gmx.de
> - *
> - * This file is licensed under the terms of the GNU General Public License
> - * version 2.  This program is licensed "as is" without any warranty of
> - * any kind, whether express or implied.
>    */
> +
>   #include <linux/workqueue.h>
>   #include <linux/string.h>
>   #include <linux/delay.h>
> diff --git a/arch/powerpc/platforms/embedded6xx/mpc10x.h b/arch/powerpc/platforms/embedded6xx/mpc10x.h
> index ebc258fa4858..e2179edd038d 100644
> --- a/arch/powerpc/platforms/embedded6xx/mpc10x.h
> +++ b/arch/powerpc/platforms/embedded6xx/mpc10x.h
> @@ -1,3 +1,4 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
>   /*
>    * Common routines for the Motorola SPS MPC106/8240/107 Host bridge/Mem
>    * ctlr/EPIC/etc.
> @@ -5,11 +6,9 @@
>    * Author: Mark A. Greer
>    *         mgreer@mvista.com
>    *
> - * 2001 (c) MontaVista, Software, Inc.  This file is licensed under
> - * the terms of the GNU General Public License version 2.  This program
> - * is licensed "as is" without any warranty of any kind, whether express
> - * or implied.
> + * 2001 (c) MontaVista, Software, Inc.
>    */
> +
>   #ifndef __PPC_KERNEL_MPC10X_H
>   #define __PPC_KERNEL_MPC10X_H
>   
> diff --git a/arch/powerpc/platforms/embedded6xx/storcenter.c b/arch/powerpc/platforms/embedded6xx/storcenter.c
> index e49880e8dab8..d069c7401134 100644
> --- a/arch/powerpc/platforms/embedded6xx/storcenter.c
> +++ b/arch/powerpc/platforms/embedded6xx/storcenter.c
> @@ -1,3 +1,4 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>   /*
>    * Board setup routines for the storcenter
>    *
> @@ -5,10 +6,6 @@
>    * Copyright 2007 Andy Wilcox, Jon Loeliger
>    *
>    * Based on linkstation.c by G. Liakhovetski
> - *
> - * This file is licensed under the terms of the GNU General Public License
> - * version 2.  This program is licensed "as is" without any warranty of
> - * any kind, whether express or implied.
>    */
>   
>   #include <linux/kernel.h>


