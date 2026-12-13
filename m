Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 161C1606A31D
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 05:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h1K/WgO3
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnBLj1th8z2yks;
	Sun, 13 Dec 2026 16:14:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::533" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797138861;
	cv=pass; b=PkmtzLGhpeE4zMiqbZA1g4FBbBWX4mEIgyixE5bi4q2eC4hx5ytuQvIfbFfBrkH2BEkUihB49iUMSflg7+MqTIb7aNmIo/59d6A1GKYwST4ktc9ScoHKXH7Gana2LOdN6osi0E1wTDZua3iOPuohj7hO8JCtfNUMlq/twQVF7JhDzpb/GZyDPXAUIjzyEaR0opMOZQgOu/F+ADJGWsPv2croPvT98mJeyoimYhVTVmlqprpJl8fRpHoYAAR+bS9FkgxvbT7q8LcBUQGsKLSRGIYnmvetg2Doyrt3YwM3KwF3UFCxHb2Z/bJAno/xLb9sZJ0HO5nutzjIb79mN6qCLg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797138861; c=relaxed/relaxed;
	bh=ZG69ZxbQz9xAf3F5BrzPZH6hQXr2NNcRfFm2zgpMDzo=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=V/5N5k5qQ67AkCCSSTV2e4fGmOuMWYb9anbkfEhkmMycAVCOVGauTxiRmOag1cNHztSe7Ti+uUmKFGWM35DazWYXanW7kUyFPvEOJIMCybqASgP8MKcSUQbsLG/gnpIRdMlaqR1OINq+YBRQEVB0gfAqUU6srg8Ptn1y3T5V0PUDHBo9FgiWAIOvcKZq96fcvwN61aGl5K0Tr1HTf3h3T/hz66BbGKu4cO2SiiSiIRPcHb6XCi0F2I74/evmPq+8vfUQi0kQZC7ukSHmgegvGt/0tgPrFRoIGp4/DSn2NFpL9lvy3uwQfOgcseUAZdXq4eJcDwMPDqLpDlDog+MFAA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h1K/WgO3; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::533; helo=mail-ed1-x533.google.com; envelope-from=rosenp@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h1K/WgO3;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::533; helo=mail-ed1-x533.google.com; envelope-from=rosenp@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ed1-x533.google.com (mail-ed1-x533.google.com [IPv6:2a00:1450:4864:20::533])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnBLg261Jz2ykn
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 16:14:18 +1100 (AEDT)
Received: by mail-ed1-x533.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso2810087a12.1
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 21:14:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797138853; cv=none;
        d=google.com; s=arc-20260327;
        b=JfDBPUW0pR1FQn5pPWqk04Z//dWP6i51rJZ2Ii4MOIMFn89Pe4H7ZcBrZ/YMJ9K/MR
         4cgTeEjT7/5IzYJPIlX5GAZh7f6gJw+b3PP6eANOxQnMK7PfiU0epYNCtj7XrhRKGBMP
         QlsdMYeoHQvh1BsmB828umFsgDUmrjjTjTmIF5vTLeqNjNEiKk35CYUU2Xu0w9UUWnnS
         jrdCMf3r+Vec5WxaJv7+DaFng3DwY+nSNyJaNCGUeVq762yDYObeAk/Q95YZwNAXMAD0
         BWUX7caOdZcWE0vbs0odlFgqY5e7gUTVdldbioZFtjj979W7ic/lIYpB9neRRgXJlOD3
         xB6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZG69ZxbQz9xAf3F5BrzPZH6hQXr2NNcRfFm2zgpMDzo=;
        fh=tla6YRdc+MR5aAk8DHIgNYlGZ4qdHJ4o8CVwBz5YZY8=;
        b=rYo3uQ2M0MrAidmw+DnxLRmthTteJrvwgabwZS1caI1fgrci/LRZwXLfoaPiUukbOr
         rJWbqUVEmM8fjBHtb5DfkkSzAtkkEZounOCfOcLqCM+kT+qn7NlBbXyvRCxhFrjcg+WH
         QiusEGbisVoGDyuL7OX5yN0sPOMa9xWSLKTlbrYjqyELDjwEaB4HfP0cD/kjsmU36iOE
         kb5HL9udku6fNg+qBlVVi7LE+vszTaLPdCtNMoIXIYYATjP6x7DRqs7s5B0NtWoAxKNu
         /3M+Mb1H5iVrki64EA4NpuoThtD9YFDsIra77PBR6TzAQ/75/wT0TqLVonHX0MW4xy1T
         Y/YA==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138853; x=1797743653; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZG69ZxbQz9xAf3F5BrzPZH6hQXr2NNcRfFm2zgpMDzo=;
        b=h1K/WgO3JRwBYWzTBi/jGms/PRvMYzcymnzs8vQNHnLAmD4Bmj4UHqQksh5GcBoS14
         vbXi3+I3DF/0NoBh8Af3CGqxwUSfy3Zhxm6fBLACrDN41lb/0ByOOAepR7gDwKYBH++y
         O9hrO0kv/mk+3zLNkY4st8WWSrRrpx09GNYkyZEFMZG2fspkNvIRe8qUq/2Sz2F7vnlm
         4fTv8VxIariXZkFRNIEVH5Ok0uLPPYB8qrBHws5ODbmMQiItP3NSwmh+CWNIktPQjBpm
         Oqsyh7hYd8W4xq+XZTuUYDQwcKRw3RvhDS48bhqJUaf+VVtqos6TfiRwn2ac49BL8SAu
         1/tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138853; x=1797743653;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZG69ZxbQz9xAf3F5BrzPZH6hQXr2NNcRfFm2zgpMDzo=;
        b=23jwOZvUatQn4ZP0HwvuBDBoZUrkirrcat4Oriv18iErHAruYXtzBKlGZ+ICTsompX
         /L1weE3mBovrEwFQEf0zRwVuQBDxidAA5YScIlhmqT8qmEmQHgWa3QX8ikiGhwV7JM9v
         CAFh/wITpDF0FsXl09lSiRtJcP8HN11Dcb74HJYgQvg3xTbLZEaVG/4FpojudHGDxlxK
         nVu37taHhRs6vvMAb2a52ynllO1yR+daMipdHqK+WUj25+sKHURdpKapmAgob/dWq5KV
         E2F+g74dk1109tLBfqMzSG4rY00/RkfoK3bbZhT28WhsNOh0b4dYXAV1/7uC6pie8o62
         PS7w==
X-Forwarded-Encrypted: i=1; AL+hErE73Zdky6M9LxTCOO//umaHfpojlvUkNqjp5vmDix5/fLeJe7+ORtIPVf7LnyJlDEywSJI9V9O99I6CRZk=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFFsaa0a1fRa6E7ZR4ynKjU8d15JX8eGvbmJA8ki2ehm0UhjvFY
	M+cJ6pnuuSaJkTEnLKcHBKSo7wguzZrLJZ7KtU3eo07fGxEXImT1OxM5fzxjAoAcx4mDMYjJKVt
	XLXXelUt5HJBAy/XQV2oQpvB73Q1W5yM=
X-Gm-Gg: AZFdTZcnq6urMKKfAyKlSVukVSNY+USl2sHqjR00zpFwFaIP1K5E4TbkU4ou8kHgBMZ
	WpjjA07GwIOtGKHoKOtGHNL80cPczeWwx4NmSRy2e7PobsH4zs0OS3Gbye/GHX6Qa7WI+276vQW
	rONL4HTFAv9wDWhUrbSnC8wUvC49jayD+DksdXQd6bkTRKa2kW9FrBkmcGld/kVNeHIxY0l6Nmd
	pLbNxrYC55QTYSaZUd8UTzHCMy+M6b9w4lVfvc1D7eYDF9GcnlcTHpOlYekUU+r/25LTwzssxOg
	E960r/LSkKGBOz3o+QbFNExtiXiD8dWKXPGUvNaVCQyNxIowxpxV/OQ3jPcLeLdgw2QW5OUb9MV
	c2PGQ4GCJ9RpIJPiIz4fOgHDHdMa/rC3wwIolPugL6x+AUZvoEA4/lRA2vRLlnp7lirDfhgT/F+
	Af0V+8MW8v/TY6VF5jpK9PtfBaR+c+v10B/AcnZiJ3dJvPEgeFBjxoySghQyKj8zNsQEhFM5b1N
	LIOqak93SRdErptDTHYYm1Jsn96rjfuq3YstJKGGMNtLjBkiyUdmEtYfx3ZKMTBF/E30iGcHCaa
	S7BA9f8EOUNkXL7ZG0QKabvidKzlPXQu3kTkWHOsdFl9YGJamQC9
X-Received: by 2002:a05:6402:5512:b0:6ba:c8f5:180d with SMTP id
 4fb4d7f45d1cf-6c3c649a372mr1262191a12.19.1797138853368; Sat, 12 Dec 2026
 21:14:13 -0800 (PST)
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
References: <20261212041819.2913099-1-yuanfuxie@stu.pku.edu.cn> <179713561197.3136.7415583933669808796@kernel.org>
In-Reply-To: <179713561197.3136.7415583933669808796@kernel.org>
From: Rosen Penev <rosenp@gmail.com>
Date: Sat, 12 Dec 2026 21:14:02 -0800
X-Gm-Features: Aa3M54p_6uJL4fwsGPCJPUHAgEHbkQxa9dGza6NU10Q3NYpdeKIVPaYcmlLoRSo
Message-ID: <CAKxU2N8+mrDJ=mXxdknDrRXyBmDOvmrUrGUKWtjL9xH-=6NAQw@mail.gmail.com>
Subject: Re: [PATCH net] net: ucc_geth: init priv fields before register_netdev
To: netdev-bot+sashiko@kernel.org
Cc: yuanfuxie@stu.pku.edu.cn, netdev@vger.kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	stable@vger.kernel.org, kees@kernel.org, maxime.chevallier@bootlin.com, 
	horms@kernel.org, linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 8:20=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 (2) =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The patch moves the private-field assignments ahead of
>   devm_register_netdev(), but ucc_geth_probe() still initializes netdev=
=E2=80=A6
>
> Pre-existing issues:
> - [High] ucc_geth registers its netdev with devm_register_netdev(), so
>   unregister_netdev() runs only from devres_release_all(), after probe=E2=
=80=A6
> - [High] uec_get_regs() in
>   drivers/net/ethernet/freescale/ucc_geth_ethtool.c reads ugeth->ug_regs=
=E2=80=A6
>
> --
>
> net: ucc_geth: init priv fields before register_netdev
>
> This patch moves the ugeth->ug_info, ugeth->dev, ugeth->ndev and
> ugeth->node assignments in ucc_geth_probe() to before
> devm_register_netdev(). The goal is to stop ethtool callbacks such as
> uec_get_ringparam() from seeing a NULL ug_info once the netdev is
> visible.
>
> > diff --git a/drivers/net/ethernet/freescale/ucc_geth.c b/drivers/net/et=
hernet/freescale/ucc_geth.c
> > index 7af4b5e3f38ea..0e4427b30c95f 100644
> > --- a/drivers/net/ethernet/freescale/ucc_geth.c
> > +++ b/drivers/net/ethernet/freescale/ucc_geth.c
> > @@ -3580,6 +3580,11 @@ static int ucc_geth_probe(struct platform_device=
* ofdev)
> >
> >       ugeth->phylink =3D phylink;
> >
> > +     ugeth->ug_info =3D ug_info;
> > +     ugeth->dev =3D device;
> > +     ugeth->ndev =3D dev;
> > +     ugeth->node =3D np;
> > +
> >       err =3D devm_register_netdev(&ofdev->dev, dev);
>
> [Severity: Medium]
> With the assignments moved, ucc_geth_probe() still initializes netdev sta=
te
> after the device is published. of_get_ethdev_address() runs after
> devm_register_netdev() has returned:
>
> ucc_geth_probe()
>     devm_register_netdev(&ofdev->dev, dev);
>     ...
>     of_get_ethdev_address(np, dev);
>         eth_hw_addr_set()
>             dev_addr_mod()
>                 rb_erase(&ha->node, &dev->dev_addrs.tree);
>                 memcpy(&ha->addr[offset], addr, len);
>                 memcpy(&dev->dev_addr_shadow[offset], addr, len);
>                 __hw_addr_insert(&dev->dev_addrs, ha, dev->addr_len);
>
> This runs without RTNL or dev_addr_sem held.
>
> A concurrent SIOCSIFHWADDR or RTM_SETLINK IFLA_ADDRESS takes both locks a=
nd
> goes through ucc_geth_set_mac_addr()->eth_hw_addr_set()->dev_addr_mod() o=
n
> the same dev_addrs tree.
>
> Can these two updates interleave and trigger the WARN in dev_addr_check()
> or __hw_addr_insert(), or corrupt dev->dev_addrs.tree?
>
> The commit message also says:
>
>   The ndo_open path cannot reach the uninitialized fields before the MAC
>   is written, because eth_validate_addr() rejects the all-zero address
>
> Does this still hold once userspace has set a valid MAC in this window?
> With this patch ucc_geth_open() can succeed there, because ugeth->dev is
> now set and this call no longer faults:
>
>     err =3D phylink_of_phy_connect(ugeth->phylink, ugeth->dev->of_node, 0=
);
>
> ucc_geth_init_mac() would then program MACSTNADDR1/2 from the user's
> address. After that, probe overwrites dev->dev_addr with the DT/nvmem MAC=
,
> without going through ndo_set_mac_address and without NETDEV_CHANGEADDR.
>
> Wouldn't the hardware then keep filtering on the old address while the
> kernel reports the new one?
>
> The RTM_NEWLINK and uevent sent at registration also advertise
> 00:00:00:00:00:00, and nothing is sent after the MAC is written.
>
> Could of_get_ethdev_address() and its -EPROBE_DEFER check move before
> devm_register_netdev() as well, so that registration is the last step of
> probe that can fail? That would also remove the phylink_destroy() unwind
> that currently runs after registration.
>
> >       if (err) {
> >               if (netif_msg_probe(ugeth))
> > @@ -3592,11 +3597,6 @@ static int ucc_geth_probe(struct platform_device=
* ofdev)
> >       if (err =3D=3D -EPROBE_DEFER)
> >               goto err_destroy_phylink;
>
> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch, but it
> sits right next to the reordered lines. The netdev is registered with
> devm_register_netdev(), so unregister_netdev() only runs from devres. Tha=
t
> happens after probe fails or after ucc_geth_remove() returns.
>
> If of_get_ethdev_address() returns -EPROBE_DEFER (for example passed on
> from the nvmem MAC provider), this goto runs:
>
> err_destroy_phylink:
>         phylink_destroy(phylink);
> err_put_tbi:
>         of_node_put(ug_info->tbi_node);
>
> while the netdev is still registered. ugeth->phylink is left pointing at
> the memory that phylink_destroy() freed with kfree(pl) until devres
> unregisters the device.
>
> In that window, can unprivileged ethtool getters pass the freed phylink t=
o
> phylink_ethtool_*()? Examples are ETHTOOL_GLINKSETTINGS
> (uec_get_ksettings()), ETHTOOL_GPAUSEPARAM (uec_get_pauseparam()) and
> get_wol.
>
> The remove path seems to have the same ordering problem:
>
> static void ucc_geth_remove(struct platform_device* ofdev)
> {
>         ...
>         ucc_geth_memclean(ugeth);
>         phylink_destroy(ugeth->phylink);
>         of_node_put(ugeth->ug_info->tbi_node);
> }
>
> ucc_geth_memclean() frees the TX/RX rings and skbs and the MURAM. It
> ucc_fast_free()s uccf and sets it to NULL, and it iounmaps ug_regs. If th=
e
> interface is up, TX, NAPI and the IRQ handler can keep running against th=
e
> freed rings until devres runs.
>
> Devres then does:
>
> unregister_netdev()
>   dev_close()
>     ucc_geth_close()
>       ucc_geth_stop()
>         phylink_stop(ugeth->phylink)      <- phylink already freed
>         ugeth_disable()
>           uccf->enabled_tx                <- uccf is NULL
>       phylink_disconnect_phy(ugeth->phylink)
>
> Does unbind or rmmod of an interface that is up end in a use-after-free
> followed by a NULL pointer dereference here?
>
> This ordering appears to come from the devm_register_netdev conversion
> (85d05befbbfc) and the phylink conversion (53036aa8d031).
>
> Moving of_get_ethdev_address() and its -EPROBE_DEFER check before
> devm_register_netdev() would address the probe side. Unregistering the
> netdev before teardown in ucc_geth_remove() would address the remove side=
.
I agree with this.  of_get_ethdev_address should move as well.
>
> [ ... ]
>
> [Severity: High]
> This isn't a bug introduced by this patch, but uec_get_regs() in
> drivers/net/ethernet/freescale/ucc_geth_ethtool.c reads through
> ugeth->ug_regs without checking it for NULL:
>
>         u32 __iomem *ug_regs =3D (u32 __iomem *)ugeth->ug_regs;
>         u32 *buff =3D p;
>
>         for (i =3D 0; i < sizeof(struct ucc_geth) / sizeof(u32); i++)
>                 buff[i] =3D in_be32(&ug_regs[i]);
>
> ug_regs is only mapped in ucc_struct_init(). That is reached from
> ucc_geth_init_mac() via ucc_geth_open(), ucc_geth_resume() and
> ucc_geth_timeout_work(), never from probe. ucc_geth_memclean() unmaps it
> and sets it back to NULL on every stop.
>
> Can ethtool -d (ETHTOOL_GREGS) on an interface that is registered but not
> open oops here while RTNL is held? ethtool_get_regs() calls
> ops->get_regs() without checking netif_running(). This covers both the
> time between probe and the first open and any time after an ifdown.
>
> uec_get_ethtool_stats() in the same file already handles a NULL ug_regs:
>
>         if (ugeth->ug_regs)
>                 base =3D (u32 __iomem *)&ugeth->ug_regs->tx64;
>         else
>                 base =3D NULL;
>
> Should uec_get_regs() have a similar check?
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261212041819.2913099-1-yuanfuxie%40stu.pku.edu.cn

