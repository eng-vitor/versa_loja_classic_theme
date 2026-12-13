{**
 * Copyright since 2007 PrestaShop SA and Contributors
 * PrestaShop is an International Registered Trademark & Property of PrestaShop SA
 *
 * NOTICE OF LICENSE
 *
 * This source file is subject to the Academic Free License 3.0 (AFL-3.0)
 * that is bundled with this package in the file LICENSE.md.
 * It is also available through the world-wide-web at this URL:
 * https://opensource.org/licenses/AFL-3.0
 * If you did not receive a copy of the license and are unable to
 * obtain it through the world-wide-web, please send an email
 * to license@prestashop.com so we can send you a copy immediately.
 *
 * DISCLAIMER
 *
 * Do not edit or add to this file if you wish to upgrade PrestaShop to newer
 * versions in the future. If you wish to customize PrestaShop for your
 * needs please refer to https://devdocs.prestashop.com/ for more information.
 *
 * @author    PrestaShop SA and Contributors <contact@prestashop.com>
 * @copyright Since 2007 PrestaShop SA and Contributors
 * @license   https://opensource.org/licenses/AFL-3.0 Academic Free License 3.0 (AFL-3.0)
 *}
{block name='header_banner'}
  <div class="header-banner">
    <p>A loja com a maior variedade e versatilidade do brasil!</p>
    {hook h='displayBanner'}
  </div>
{/block}

{block name='header_nav'}
  <nav class="header-nav">
    <div class="container">
      <div class="row">
    <div class="hidden-sm-down">
       <div class="col-md-5 col-xs-12">
            <div class="social-media">
				    		<p class="d-flex">
				    			<a href="https://www.facebook.com/versaloja" class="d-flex align-items-center justify-content-center" target="_blank"><img width="38" height="38" src="https://img.icons8.com/fluency/38/facebook-new.png" alt="facebook-new"/></a>
				    			<a href="http://tiktok.com/@versalojaoficial" class="d-flex align-items-center justify-content-center" target="_blank"><img width="38" height="38" src="https://img.icons8.com/color-glass/38/tiktok.png" alt="tiktok"/></a>
				    			<a href="https://www.instagram.com/versalojaofc" class="d-flex align-items-center justify-content-center" target="_blank"><img width="38" height="38" src="https://img.icons8.com/fluency/38/instagram-new.png" alt="instagram-new"/></a>
				    		</p>
			      </div>
 {*           {hook h='displayNav1'} *}
          </div>
          <div class="col-md-7 right-nav">
              {hook h='displayNav2'}
          </div>
        </div>
        <div class="hidden-md-up text-sm-center mobile">
          <div class="float-xs-left" id="menu-icon">
            <i class="material-icons d-inline">&#xE5D2;</i>
          </div>
          <div class="float-xs-right" id="_mobile_cart"></div>
          <div class="float-xs-right" id="_mobile_user_info"></div>
          <div class="top-logo" id="_mobile_logo"></div>
          <div class="clearfix"></div>
        </div>
      </div>
    </div>
  </nav>
{/block}

{block name='header_top'}
  <div class="header-top">
    <div class="container">
       <div class="row">
        <div class="col-md-2 hidden-sm-down" id="_desktop_logo">
          {if $shop.logo_details}
            {if $page.page_name == 'index'}
              <h1>
                {renderLogo}
              </h1>
            {else}
              {renderLogo}
            {/if}
          {/if}
        </div>
        <div class="header-top-right col-md-10 col-sm-12 position-static">
          {hook h='displayTop'}
        </div>
      </div>
      <div id="mobile_top_menu_wrapper" class="row hidden-md-up" style="display:none;">
        <div class="js-top-menu mobile" id="_mobile_top_menu"></div>
        <div class="js-top-menu-bottom">
          <div id="_mobile_currency_selector"></div>
          <div id="_mobile_language_selector"></div>
          <div id="_mobile_contact_link"></div>
        </div>
      </div>
    </div>
  </div>
  <div class="menu-mega">
    <nav class="main-nav" aria-label="Navegação principal">
    <div class="main-nav__inner">
    <!-- Copa do Mundo -->
    <div class="nav-item nav-item--accent">
      <div class="nav-item__link">Todas as categorias
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="6 9 12 15 18 9"/></svg>
      </div>
      <div class="mega-menu">
        <div class="mega-menu__inner">
          <div class="mega-col">
              {hook h='displayLeftColumn'}
            </ul>
          </div>
          <div class="mega-col">
            <div class="mega-col__title">Em destaque</div>
            <ul class="mega-col__list">
              <li><a href="./versakits">Kits #VersaDrip</a></li>
              <li><a href="./prices-drop">VersaPromos</a></li>
              <li><a href="./versapersonalizados">Personalizados</a></li>
              <li><a href="./versaconjuntos">Conjuntos</a></li>
              <li><a href="./versautilidades">Utilidades</a></li>
            </ul>
          </div>
          <div class="col-img">
            <a href="./new-products"><img src="/versaloja/themes/versa_loja_classic/assets/banner_promo_menu.png"  alt="banner_nova_promo"></a>
            <a href="./new-products"><img src="/versaloja/themes/versa_loja_classic/assets/banner_promo_menu.png"  alt="banner_nova_promo_2"></a>
          </div>
          </div>
      </div>
    </div>
    <div class="nav-item">
      <div class="nav-item__link"><a href="./new-products">#VersaNovos</a></div>
    </div>
    <div class="nav-item">
      <div class="nav-item__link"><a href="./best-sellers">Mais vendidos</a></div>
    </div>
    <div class="nav-item">
      <div class="nav-item__link"><a href="./prices-drop">Ofertas em geral</a></div>
    </div>
    <!-- Roupas -->
    <div class="nav-item">
      <div class="nav-item__link"><a href="#">Semijóias</a></div>
    </div>

  </div>
</nav>
  </div>
  {hook h='displayNavFullWidth'}
{/block}
