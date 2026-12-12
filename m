Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC5F606A32D
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 04:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JqWHpTnA
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmZ1134nTz2y8p;
	Sat, 12 Dec 2026 15:56:53 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::535" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797051413;
	cv=pass; b=hvbR5XAESRZ7jJ42cM6UW/rqvxN9fNqYm5J54uHN5qnU0Q/WO2tU8QZ5+zTRUoJE/ZhUt4RwuD+hW93JJrBSdYUDDslc8jT6XxpbNSiyIynAtNKaU3mOhqlTOlzDlvk01q2kUBr91tDU4P//GYeHuGsHEpHpORsUYrpm3EEPxYpxIANrltT3qwEJfuVHpVcqSWX+j7MZp20U3RGDnWg4Z/HSZ8t0vspmjE9naWDG6dWSwTx7+Ky6ITuFB3RDo59vpxK0c44plj6cElWH5t+ht/PfeImJcmR0MIbvt/aIhD3LgkcrIPH5+c9qklT6E0eyRF6tZ1dtH4uxiB82KqA3eQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797051413; c=relaxed/relaxed;
	bh=l0ze+lTg68jfPiOB0lDpgUnXrZyFzNkCqCVP9aMgRD0=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=Z2KqhbipP6xKlZFh81AXXTqW5pdVrzOuxIL63cFuJxEabX29EQ+Ii3HeUlHz2GA2B8jVfpvNfgZlLKVde6BN2pWSd96VspDSL90y8xTn7/B079JjErRv3vo/Il7milgHgN/0adpqb06H3c5tpQSJV+VDQ7ISvEzLHE3j2J7TwL7o8aQ70nD13hkByJzTyPwf5I4feVPr6dEq5nEOai9fM6Op3zcaZkcTzgiStu/uZt9+4rDl7eQKneVI4jG+idEw3uin8wV1X3Vi2qZaCYUeuCXWrj61Pl0i/CYtv6D0quBaXKWqKhh9sKEp/WIzRhn/jyDK7ieZ6aBCnxZT5F9w1Q==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JqWHpTnA; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::535; helo=mail-ed1-x535.google.com; envelope-from=rosenp@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JqWHpTnA;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::535; helo=mail-ed1-x535.google.com; envelope-from=rosenp@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ed1-x535.google.com (mail-ed1-x535.google.com [IPv6:2a00:1450:4864:20::535])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmZ1001vfz2xlh
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 15:56:51 +1100 (AEDT)
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso1946132a12.3
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 20:56:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797051407; cv=none;
        d=google.com; s=arc-20260327;
        b=Ij1nPmKUT33FFB3aBbgFQNzNqGurX8533PBW/UgpheQq+IIK2l2G8ZNQ3+BJSAdXKj
         /G+c3MpyLFWHjT9uY8XHFNUPQHQzD5TYFeKKdF6foZIKK8iWBP8QfJVFP84oLMJhDYqz
         oWA045g9WOfpIuEGWVxAe/BmjOxj2D4UagZERqJs2BJr+H8Tz4lO8Qo4qzybnvgz86DJ
         nuH5nN4VEW9iyX6HgrqmILSm+kjXfr+Nhj7I42ZAm98Zfa1KM4sirzORLJxC2Ni4BkZC
         BDoeRkltXa+2EDC/1r0QJfBBFNrvEouE3NgBrYWpC6LMsTQLhLIyIq/3fbRdsjNhqNM5
         qZzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l0ze+lTg68jfPiOB0lDpgUnXrZyFzNkCqCVP9aMgRD0=;
        fh=K3+UIFh6QMQIxeHjJPc+5KVL6HKF9UIy0EtakhPjvWo=;
        b=i6EXcb42C/oHIndAybP8Zi1a+zSS/SVSlXR9+hAiImFmzNrufKB7pUMQRbkDEo/D6n
         QUd1Ir55sRhBy7NYqFWNgPZT13WFBbop/nYKZ3WYlwHMIld8cONtuTVTxwimzGuxdH0I
         YQ8swd//GoaFsQiRUz3FywtTlG5azIRJltKixJhtP05CYsXn0AI1S5yGk6j1ho6davLf
         +nbyUXA8t+fyWiHiMJq+yMmXd3gVj+3K8O97V2ZYYqy8IxdlGamYl0rexqBYDa5pdVpL
         yq/W9b7yUhZFCsOk7UVG4vwVRKMgSY3WF8lS7NxdvKa019RjF9LZ0OpHIhVOrMLHF7+P
         C7vA==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051407; x=1797656207; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l0ze+lTg68jfPiOB0lDpgUnXrZyFzNkCqCVP9aMgRD0=;
        b=JqWHpTnA01INRQE5Y5EWXXnICapVnQozjMI2muCeuGGyAU47EUawaYEZLPjBYfQnBf
         l7BOd11dhFAVxEnKyTkVwbJDY6eS8VHMbFieR+k9JRCaXtz5chpCPSEYfDgPjk5HCgPD
         8n9yqcpNTB8M6dGBZQOvbQwb6K6xKXqtOV2cj7Tsc16adz6cMBwIl32QrSJ53V1k5kVH
         oKFZaWlXb8QkLa5jQkPCRvWGFwnFvN4ypujSf8zxa91e6SEpI97lJzNs7zoxYK05h3Ak
         ehvcs3Cu3JFiB+6w+gay72H+ElvDxq8VQHvfTKdeXmRkuD1LDu7WjJW4a3wGuEZmLgir
         XMug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051407; x=1797656207;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l0ze+lTg68jfPiOB0lDpgUnXrZyFzNkCqCVP9aMgRD0=;
        b=L8YkgAn0G4ijAPI4q78xp2/iVGdgSLV95lxemDPF7eJeV1TOtUiXO1WnllJ3HxOW/1
         1tqjFg2zpnhwYaVZ7crbIV5HT24pn/st5HqN450gucJHORpaFSO2T3RNOuxiksvgjokt
         DN41/R+1b5Lr/uzq16YjDudFUQItP0BWOt/KKEtElK7f4a4aUp/nWxmFBToxMYRDH9RT
         nUwuLUTjLjK35EoloKGtp/JCdRZaizzod0nC1/KdG7EqV8xlmLvTghF/CBgb3gqJJR7z
         3J6L9+Jq8dzmoG4elGE49oaoYBALHixMZVCnMHsYlQrYAk82ZG4bGdxgWD4v8hj9LZje
         Bu1w==
X-Forwarded-Encrypted: i=1; AL+hErHMV6s/fxIzVafToKze1y60xp0dgGqP2mYd9r7itJXMOFj16uFvZLcE9q+IMaPobyGmaBoel93nfrQYH0Y=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFVKrtn8cffG4nixL45wIJvSrrE5q5HiL3Mg70mvE0WTGpDCQQ3
	keFyNrYOIqexMAQpMvgVRSpX8/hSIUG/2/NgZk2z1fCDutc4hr5DPP9Wd+oBJ4tqGGcVAx7Y1Mg
	GrRo8cT46x24C9eeaUyvMq0/1oHwQuJo=
X-Gm-Gg: AZFdTZcVEp+gAutmD8MkvWkPx03KeZHhIPE+Yi8R4CL0JGohFwC1YB1IuH53Za5M7tY
	gso0orqjcaKbfoCGd+z2NUFbVp0HIEz4xauGwQ9JpJYLXRpmd/+WuX8wYg3BhGbQECTfUkGQET6
	yHy1nS9oek5xoll7d8i9JxVykNFWhig44ZJqSupGVHJJAL9H8/OHSwjERjnfsOz4657u9sKt4pu
	BPTTiWndMB8VvbxCTmWPYPWTRNWPRNtTEfw8/A22JkWzPKQ7RjiZzpRo6cjMznZGhdk3wkyT7pP
	83DsUGflW+XP5rXT2Hb5BNhjxEa3n614yfaKzzgSlwQpXCYVJFcMr4mYN3YO7gx/u39CCFVnZ7n
	YB57D6UFrZPEpwfDf30PnUYgy3WP/VrD8dimxjOYBvOFhkqZXFTzkEOyd6cXR5cDwNHJ1zcXYLC
	UC0B3tTu0gNY48VESEB1SzlLfZ/zBEbS0Dj6001BP7xpd74zXIdVCcbdNabHQ0Hn6TLEI+6/ZJd
	lH7xRVZ6MqBJmU+EmXTRTBqjzYTuRBi8DG1ECGYlh9h1zguWRy019c+YSW2SqqMNk5r7/XCkFRl
	ZjhWRiCW6FFhSuE/TwfaCh3vEqq5Kdo=
X-Received: by 2002:a05:6402:4388:b0:6bc:5f9e:cf15 with SMTP id
 4fb4d7f45d1cf-6c16c7bced2mr2438238a12.32.1797051406589; Fri, 11 Dec 2026
 20:56:46 -0800 (PST)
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
References: <20261212041819.2913099-1-yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261212041819.2913099-1-yuanfuxie@stu.pku.edu.cn>
From: Rosen Penev <rosenp@gmail.com>
Date: Fri, 11 Dec 2026 20:56:35 -0800
X-Gm-Features: Aa3M54r6GDujDcDHBqe_VqUnSgwIbgzaKjFBpraGa4z1q3K--uLBLyj4kAzqcWI
Message-ID: <CAKxU2N8=etzj7qH1BpfvFTj3R7Ee+mPMMB0d+X3eVVLqxreVkQ@mail.gmail.com>
Subject: Re: [PATCH net] net: ucc_geth: init priv fields before register_netdev
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	stable@vger.kernel.org, kees@kernel.org, maxime.chevallier@bootlin.com, 
	horms@kernel.org, linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 8:18=E2=80=AFPM Yuanfu Xie <yuanfuxie@stu.pku.edu.c=
n> wrote:
>
> ucc_geth_probe() publishes the netdevice with devm_register_netdev(),
> which releases RTNL before returning, and only afterwards assigns
> ugeth->ug_info, ugeth->dev, ugeth->ndev and ugeth->node.  ugeth comes
> from devm_alloc_etherdev(), whose private area is zero-initialized, so
> between the registration and the assignments ugeth->ug_info is NULL
> while the device is globally visible and usable by name.
>
> During that window an ethtool rings read (ETHTOOL_GRINGPARAM over
> SIOCETHTOOL, or ETHTOOL_MSG_RINGS_GET over netlink; neither requires
> CAP_NET_ADMIN) reaches uec_get_ringparam(), which dereferences
> ug_info->bdRingLenRx[0] with ug_info =3D=3D NULL:
>
>   BUG: KASAN: null-ptr-deref in uec_get_ringparam+0x72/0xe0 [ucc_geth_dri=
ver]
>   Read of size 2 at addr 00000000000001a8 by task trigger/77
>   CPU: 1 UID: 0 PID: 77 Comm: trigger
>   Call Trace:
>    <TASK>
>    kasan_report+0x96/0xd0
>    uec_get_ringparam+0x72/0xe0 [ucc_geth_driver]
>    dev_ethtool_locked+0x735/0x3a30
>    dev_ethtool+0x5c6/0x710
>    dev_ioctl+0x1a5/0x7a0
>    sock_do_ioctl+0x147/0x190
>    sock_ioctl+0x2f6/0x410
>    __x64_sys_ioctl+0xc6/0x110
>    do_syscall_64+0x116/0x5f0
>   </TASK>
>
> The crash happens while the trigger holds RTNL, so networking
> configuration also hangs afterwards.  The ndo_open path cannot reach
> the uninitialized fields before the MAC is written, because
> eth_validate_addr() rejects the all-zero address; after
> of_get_ethdev_address() writes the MAC only a few instructions remain
> before the assignments.
>
> Fix this by moving the four assignments before devm_register_netdev().
> All right-hand sides (ug_info, device, dev, np) are already available
> at that point, and no failure or remove path depends on the fields
> staying NULL until after registration.
>
> Found by a static analysis of probe() ordering in network drivers.
>
> Fixes: ce973b141dfa ("[PATCH] Freescale QE UCC gigabit ethernet driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Reviewed-by: Rosen Penev <rosenp@gmail.com>
> ---
> Tested on the shared x86 forensic kernel (Linux v7.3, KASAN + LOCKDEP).  =
The
> window is only a few instructions wide, so a kprobe module (included with=
 the
> private reproducer) delays the return of register_netdev() by 1500 ms to
> widen it, and the device is a synthetic platform_device whose OF node mat=
ches
> the driver, built out-of-tree with a compat shim for the PPC big-endian
> accessors; the driver sources were byte-identical copies of v7.3
> (ucc_geth.c 4a56c99477e4..., ucc_geth_ethtool.c c69d4aa1aa83...,
> ucc_geth.h 5fe120ab851d..., each identical to master b83b037f934e).  Befo=
re
> the patch, 3 out of 3 runs hit "BUG: KASAN: null-ptr-deref in
> uec_get_ringparam [ucc_geth_driver]"; after the patch, the same trigger
> produced no crash over 10000 ETHTOOL_GRINGPARAM rounds in the same widene=
d
> window.  A further unpatched run in which the trigger dropped to uid/gid
> 65534 immediately before the ioctl hit the same report, with UID: 65534
> in the KASAN header (the ioctl itself needs no CAP_NET_ADMIN).
> Also builds clean on PPC32 (v7.3, four builds, no new warnings).
> On current master the patch was verified with git am and checkpatch only.
>
> A reproducer for this issue can be provided privately on request.
>  drivers/net/ethernet/freescale/ucc_geth.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/net/ethernet/freescale/ucc_geth.c b/drivers/net/ethe=
rnet/freescale/ucc_geth.c
> index 7af4b5e3f38e..0e4427b30c95 100644
> --- a/drivers/net/ethernet/freescale/ucc_geth.c
> +++ b/drivers/net/ethernet/freescale/ucc_geth.c
> @@ -3580,6 +3580,11 @@ static int ucc_geth_probe(struct platform_device* =
ofdev)
>
>         ugeth->phylink =3D phylink;
>
> +       ugeth->ug_info =3D ug_info;
> +       ugeth->dev =3D device;
> +       ugeth->ndev =3D dev;
> +       ugeth->node =3D np;
> +
>         err =3D devm_register_netdev(&ofdev->dev, dev);
>         if (err) {
>                 if (netif_msg_probe(ugeth))
> @@ -3592,11 +3597,6 @@ static int ucc_geth_probe(struct platform_device* =
ofdev)
>         if (err =3D=3D -EPROBE_DEFER)
>                 goto err_destroy_phylink;
>
> -       ugeth->ug_info =3D ug_info;
> -       ugeth->dev =3D device;
> -       ugeth->ndev =3D dev;
> -       ugeth->node =3D np;
> -
>         return 0;
>
>  err_destroy_phylink:
> --
> 2.43.0
>

